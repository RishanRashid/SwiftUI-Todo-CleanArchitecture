//
//  TodoUseCases.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

extension TodoUseCases {
    static var preview: TodoUseCases {
        let repository = LocalTodoRepository(
            todos: [
                TodoItem(
                    title: "Review assignment",
                    description: "Check Clean Architecture, MVVM, and Firestore requirements.",
                    isCompleted: true
                ),
                TodoItem(
                    title: "Build to-do CRUD",
                    description: "Create, edit, delete, refresh, and toggle completion."
                )
            ]
        )

        let fetchTodos = FetchTodosUseCase(repository: repository)
        let createTodo = CreateTodoUseCase(repository: repository)
        let updateTodo = UpdateTodoUseCase(repository: repository)

        return TodoUseCases(
            fetchTodos: fetchTodos,
            createTodo: createTodo,
            updateTodo: updateTodo,
            deleteTodo: DeleteTodoUseCase(repository: repository),
            toggleTodoCompletion: ToggleTodoCompletionUseCase(updateTodo: updateTodo)
        )
    }
}
