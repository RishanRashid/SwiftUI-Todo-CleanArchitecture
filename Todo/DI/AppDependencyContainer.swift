//
//  AppDependencyContainer.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import Foundation

#if canImport(FirebaseCore)
import FirebaseCore
#endif

final class AppDependencyContainer {
    static let shared = AppDependencyContainer()

    let todoUseCases: TodoUseCases

    private init() {
        let repository: TodoRepository

        #if canImport(FirebaseFirestore)
        repository = FirebaseTodoRepository()
        #else
        repository = LocalTodoRepository()
        #endif

        let fetchTodos = FetchTodosUseCase(repository: repository)
        let createTodo = CreateTodoUseCase(repository: repository)
        let updateTodo = UpdateTodoUseCase(repository: repository)

        todoUseCases = TodoUseCases(
            fetchTodos: fetchTodos,
            createTodo: createTodo,
            updateTodo: updateTodo,
            deleteTodo: DeleteTodoUseCase(repository: repository),
            toggleTodoCompletion: ToggleTodoCompletionUseCase(updateTodo: updateTodo)
        )
    }
}
