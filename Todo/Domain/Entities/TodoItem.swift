//
//  TodoItem.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

struct TodoItem: Identifiable, Equatable, Sendable {
    let id: String
    var title: String
    var description: String?
    var createdAt: Date
    var isCompleted: Bool

    init(
        id: String = UUID().uuidString,
        title: String,
        description: String? = nil,
        createdAt: Date = Date(),
        isCompleted: Bool = false
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.createdAt = createdAt
        self.isCompleted = isCompleted
    }
}

