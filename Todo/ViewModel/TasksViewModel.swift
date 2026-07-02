//
//  TasksViewModel.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//

import Foundation
import Combine

final class TasksViewModel: ObservableObject {
    enum ViewState: Equatable {
        case idle
        case loading
        case loaded
        case empty
        case failed(String)
    }

    @Published private(set) var todos: [TodoItem] = []
    @Published private(set) var state: ViewState = .idle
    @Published var draft = TodoDraft()
    @Published var editingTodo: TodoItem?
    @Published var pendingDeleteTodo: TodoItem?
    @Published var errorMessage: String?
    @Published var validationMessage: String?

    private let useCases: TodoUseCases

    init(useCases: TodoUseCases = AppDependencyContainer.shared.todoUseCases) {
        self.useCases = useCases
    }

    @MainActor
    func loadTodos() async {
        state = todos.isEmpty ? .loading : .loaded
        await refreshTodos()
    }

    @MainActor
    func refreshTodos() async {
        do {
            todos = try await useCases.fetchTodos.execute()
            state = todos.isEmpty ? .empty : .loaded
        } catch {
            handle(error)
        }
    }

    @MainActor
    func startCreating() {
        validationMessage = nil
        editingTodo = nil
        draft = TodoDraft()
    }

    @MainActor
    func startEditing(_ todo: TodoItem) {
        validationMessage = nil
        editingTodo = todo
        draft = TodoDraft(todo: todo)
    }

    @MainActor
    func saveDraft() async -> Bool {
        do {
            validationMessage = nil

            if var todo = editingTodo {
                todo.title = draft.title
                todo.description = draft.description
                todo.isCompleted = draft.isCompleted
                let updatedTodo = try await useCases.updateTodo.execute(todo)
                replace(updatedTodo)
            } else {
                let createdTodo = try await useCases.createTodo.execute(
                    title: draft.title,
                    description: draft.description
                )
                todos.insert(createdTodo, at: 0)
            }

            state = todos.isEmpty ? .empty : .loaded
            draft = TodoDraft()
            editingTodo = nil
            return true
        } catch let error as TodoValidationError {
            validationMessage = error.localizedDescription
            return false
        } catch {
            handle(error)
            return false
        }
    }

    @MainActor
    func toggleCompletion(for todo: TodoItem) async {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index].isCompleted.toggle()

        do {
            let updatedTodo = try await useCases.toggleTodoCompletion.execute(todo)
            replace(updatedTodo)
        } catch {
            todos[index].isCompleted.toggle()
            handle(error)
        }
    }

    @MainActor
    func confirmDelete(_ todo: TodoItem) {
        pendingDeleteTodo = todo
    }

    @MainActor
    func deletePendingTodo() async {
        guard let todo = pendingDeleteTodo else { return }
        pendingDeleteTodo = nil

        do {
            try await useCases.deleteTodo.execute(id: todo.id)
            todos.removeAll { $0.id == todo.id }
            state = todos.isEmpty ? .empty : .loaded
        } catch {
            handle(error)
        }
    }

    @MainActor
    private func replace(_ todo: TodoItem) {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else {
            todos.insert(todo, at: 0)
            return
        }
        todos[index] = todo
    }

    @MainActor
    private func handle(_ error: Error) {
        let message = (error as? LocalizedError)?.errorDescription
            ?? "Something went wrong. Please try again."
        errorMessage = message
        state = todos.isEmpty ? .failed(message) : .loaded
    }
}

struct TodoDraft: Equatable {
    var title = ""
    var description = ""
    var isCompleted = false

    init() {}

    init(todo: TodoItem) {
        title = todo.title
        description = todo.description ?? ""
        isCompleted = todo.isCompleted
    }
}
