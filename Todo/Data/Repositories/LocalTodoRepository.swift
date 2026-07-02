//
//  LocalTodoRepository.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//

import Foundation

actor LocalTodoRepository: TodoRepository {
    private var todos: [TodoItem]

    init(todos: [TodoItem] = []) {
        self.todos = todos
    }

    func fetchTodos() async throws -> [TodoItem] {
        todos.sorted { $0.createdAt > $1.createdAt }
    }

    func createTodo(_ todo: TodoItem) async throws -> TodoItem {
        todos.insert(todo, at: 0)
        return todo
    }

    func updateTodo(_ todo: TodoItem) async throws -> TodoItem {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else {
            throw TodoRepositoryError.notFound
        }
        todos[index] = todo
        return todo
    }

    func deleteTodo(id: String) async throws {
        todos.removeAll { $0.id == id }
    }
}

enum TodoRepositoryError: LocalizedError {
    case notFound

    var errorDescription: String? {
        switch self {
        case .notFound:
            return "The selected to-do item could not be found."
        }
    }
}

