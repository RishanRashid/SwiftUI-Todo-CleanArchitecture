//
//  TasksView.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//
import SwiftUI

struct TasksView: View {
    @StateObject private var viewModel: TasksViewModel
    @State private var isShowingEditor = false

    init(viewModel: TasksViewModel = TasksViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("To-Dos")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            viewModel.startCreating()
                            isShowingEditor = true
                        } label: {
                            Label("Add To-Do", systemImage: "plus")
                        }
                    }
                }
                .task {
                    await viewModel.loadTodos()
                }
                .refreshable {
                    await viewModel.refreshTodos()
                }
                .sheet(isPresented: $isShowingEditor) {
                    TodoEditorView(
                        title: viewModel.editingTodo == nil ? "New To-Do" : "Edit To-Do",
                        draft: $viewModel.draft,
                        validationMessage: viewModel.validationMessage,
                        onCancel: {
                            isShowingEditor = false
                        },
                        onSave: {
                            if await viewModel.saveDraft() {
                                isShowingEditor = false
                            }
                        }
                    )
                }
                .alert("Delete To-Do?", isPresented: deleteBinding) {
                    Button("Cancel", role: .cancel) {
                        viewModel.pendingDeleteTodo = nil
                    }
                    Button("Delete", role: .destructive) {
                        Task {
                            await viewModel.deletePendingTodo()
                        }
                    }
                } message: {
                    Text("This item will be permanently removed.")
                }
                .alert("Error", isPresented: errorBinding) {
                    Button("OK", role: .cancel) {
                        viewModel.errorMessage = nil
                    }
                } message: {
                    Text(viewModel.errorMessage ?? "Something went wrong.")
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading to-dos")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .empty:
            ContentUnavailableView(
                "No To-Dos",
                systemImage: "checklist",
                description: Text("Tap the plus button to add your first task.")
            )
        case .failed(let message):
            ContentUnavailableView(
                "Unable to Load To-Dos",
                systemImage: "wifi.exclamationmark",
                description: Text(message)
            )
        case .loaded:
            List {
                ForEach(viewModel.todos) { todo in
                    TodoRowView(todo: todo) {
                        Task {
                            await viewModel.toggleCompletion(for: todo)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        viewModel.startEditing(todo)
                        isShowingEditor = true
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            viewModel.confirmDelete(todo)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .listStyle(.plain)
        }
    }

    private var deleteBinding: Binding<Bool> {
        Binding(
            get: { viewModel.pendingDeleteTodo != nil },
            set: { _ in }
        )
    }

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { isPresented in
                if !isPresented {
                    viewModel.errorMessage = nil
                }
            }
        )
    }
}
