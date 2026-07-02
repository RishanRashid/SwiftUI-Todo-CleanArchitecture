//
//  TodoUseCases.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

struct TodoUseCases: Sendable {
    let fetchTodos: FetchTodosUseCase
    let createTodo: CreateTodoUseCase
    let updateTodo: UpdateTodoUseCase
    let deleteTodo: DeleteTodoUseCase
    let toggleTodoCompletion: ToggleTodoCompletionUseCase
}

struct FetchTodosUseCase: Sendable {
    private let repository: TodoRepository

    init(repository: TodoRepository) {
        self.repository = repository
    }

    func execute() async throws -> [TodoItem] {
        try await repository.fetchTodos()
    }
}

struct CreateTodoUseCase: Sendable {
    private let repository: TodoRepository

    init(repository: TodoRepository) {
        self.repository = repository
    }

    func execute(title: String, description: String?) async throws -> TodoItem {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else {
            throw TodoValidationError.emptyTitle
        }

        let cleanDescription = description?
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .nilIfEmpty

        let todo = TodoItem(title: cleanTitle, description: cleanDescription)
        return try await repository.createTodo(todo)
    }
}

struct UpdateTodoUseCase: Sendable {
    private let repository: TodoRepository

    init(repository: TodoRepository) {
        self.repository = repository
    }

    func execute(_ todo: TodoItem) async throws -> TodoItem {
        let cleanTitle = todo.title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else {
            throw TodoValidationError.emptyTitle
        }

        var updatedTodo = todo
        updatedTodo.title = cleanTitle
        updatedTodo.description = todo.description?
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .nilIfEmpty

        return try await repository.updateTodo(updatedTodo)
    }
}

struct DeleteTodoUseCase: Sendable {
    private let repository: TodoRepository

    init(repository: TodoRepository) {
        self.repository = repository
    }

    func execute(id: String) async throws {
        try await repository.deleteTodo(id: id)
    }
}

struct ToggleTodoCompletionUseCase: Sendable {
    private let updateTodo: UpdateTodoUseCase

    init(updateTodo: UpdateTodoUseCase) {
        self.updateTodo = updateTodo
    }

    func execute(_ todo: TodoItem) async throws -> TodoItem {
        var updatedTodo = todo
        updatedTodo.isCompleted.toggle()
        return try await updateTodo.execute(updatedTodo)
    }
}

enum TodoValidationError: LocalizedError, Equatable {
    case emptyTitle

    var errorDescription: String? {
        switch self {
        case .emptyTitle:
            return "Title cannot be empty."
        }
    }
}

private extension String {
    var nilIfEmpty: String? {
        isEmpty ? nil : self
    }
}

