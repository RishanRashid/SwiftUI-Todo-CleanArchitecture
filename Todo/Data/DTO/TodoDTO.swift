//
//  TodoData.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

struct TodoData: Sendable {
    let id: String
    let title: String
    let description: String?
    let createdAt: Date
    let isCompleted: Bool

    init(
        id: String,
        title: String,
        description: String?,
        createdAt: Date,
        isCompleted: Bool
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.createdAt = createdAt
        self.isCompleted = isCompleted
    }

    init(todo: TodoItem) {
        id = todo.id
        title = todo.title
        description = todo.description
        createdAt = todo.createdAt
        isCompleted = todo.isCompleted
    }

    func toDomain() -> TodoItem {
        TodoItem(
            id: id,
            title: title,
            description: description,
            createdAt: createdAt,
            isCompleted: isCompleted
        )
    }
}

struct Item: Identifiable {
    let id = UUID()
    var timestamp: Date
}
