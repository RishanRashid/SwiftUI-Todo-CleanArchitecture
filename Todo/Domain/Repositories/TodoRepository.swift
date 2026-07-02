//
//  TodoRepository.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

protocol TodoRepository: Sendable {
    func fetchTodos() async throws -> [TodoItem]
    func createTodo(_ todo: TodoItem) async throws -> TodoItem
    func updateTodo(_ todo: TodoItem) async throws -> TodoItem
    func deleteTodo(id: String) async throws
}

