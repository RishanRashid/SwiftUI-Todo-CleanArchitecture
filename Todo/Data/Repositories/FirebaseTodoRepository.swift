//
//  FirebaseTodoRepository.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

#if canImport(FirebaseFirestore)
import FirebaseFirestore

final class FirebaseTodoRepository: TodoRepository {
    private let collection: CollectionReference

    init(database: Firestore = Firestore.firestore()) {
        collection = database.collection("todos")
    }

    func fetchTodos() async throws -> [TodoItem] {
        let snapshot = try await collection
            .order(by: "createdAt", descending: true)
            .getDocuments()

        return snapshot.documents.map { document in
            makeDTO(id: document.documentID, data: document.data()).toDomain()
        }
    }

    func createTodo(_ todo: TodoItem) async throws -> TodoItem {
        let document = collection.document(todo.id)
        try await document.setData(makeData(from: todo), merge: false)
        return todo
    }

    func updateTodo(_ todo: TodoItem) async throws -> TodoItem {
        try await collection.document(todo.id).setData(makeData(from: todo), merge: true)
        return todo
    }

    func deleteTodo(id: String) async throws {
        try await collection.document(id).delete()
    }

    private func makeDTO(id: String, data: [String: Any]) -> TodoData {
        let timestamp = data["createdAt"] as? Timestamp

        return TodoData(
            id: id,
            title: data["title"] as? String ?? "",
            description: data["description"] as? String,
            createdAt: timestamp?.dateValue() ?? Date(),
            isCompleted: data["isCompleted"] as? Bool ?? false
        )
    }

    private func makeData(from todo: TodoItem) -> [String: Any] {
        var data: [String: Any] = [
            "title": todo.title,
            "createdAt": Timestamp(date: todo.createdAt),
            "isCompleted": todo.isCompleted
        ]

        data["description"] = todo.description
        return data
    }
}

#endif
