//
//  TodoListView.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import SwiftUI

struct TodoListView: View {
    
    @StateObject var viewModel: TodoListViewModel
    @ObservedObject var appRoute: AppRouter
    
    private let viewModelFactory: ViewModelFactory
    
    public init(viewModel: TodoListViewModel, appRoute: AppRouter, viewModelFactory: ViewModelFactory) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.appRoute = appRoute
        self.viewModelFactory = viewModelFactory
    }
    
    public var body: some View {
        NavigationStack(path: $appRoute.route) {
            content
                .navigationTitle("Todos")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            viewModel.showAddView()
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .alert(
                    "Error",
                    isPresented: Binding(
                        get: { viewModel.hasError },
                        set: { if !$0 { viewModel.clearError() } }
                    )
                ) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text(viewModel.error ?? "An unknown error occurred.")
                }
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .add:
                        AddTodoView(viewModel: viewModelFactory.makeAddTodoViewModel(), router: appRoute)
                    case .todolist:
                        EmptyView()
                    case .edit(todo: let todo):
                        EditTodoView(viewModel: viewModelFactory.makeEditTodoViewModel(todo: todo), router: appRoute)
                    }
                }
                .task {
                    await viewModel.fetchTodos()
                }
                .onChange(of: appRoute.route) {
                    Task {
                        await viewModel.fetchTodos()
                    }
                }
        }
    }
    
    private var content: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let error = viewModel.error {
                VStack {
                    Text(error)
                        .foregroundStyle(Color.red)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    Button {
                        Task { await viewModel.fetchTodos() }
                    } label: {
                        Text("Retry")
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.todos.isEmpty {
                TodoEmptyView(image: "checklist", title: "No todos yet", description: "Tap the + button to add your first todo.")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(viewModel.todos) { todo in
                        Button {
                            viewModel.showEditView(todo: todo)
                        } label: {
                            TodoRowView(todo: todo)
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete { indexSet in
                        Task {
                            await viewModel.deleteTodo(indexset: indexSet)
                        }
                    }
                    .refreshable {
                        viewModel.refresh()
                    }
                }
            }
        }
    }
}
