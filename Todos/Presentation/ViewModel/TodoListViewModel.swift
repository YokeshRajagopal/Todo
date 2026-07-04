//
//  TodoListViewModel.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation
import Combine

@MainActor
class TodoListViewModel: ObservableObject {
    @Published var todos: [Todo] = []
    @Published var isLoading: Bool = false
    @Published var error: String?
    @Published var hasError: Bool = false
    
    private var fetchTodosUseCase: FetchTodoUsecase
    private var deleteTodoUseCase: DeleteTodoUsecase
    private var router: AppRouter
    
    init (fetchTodosUseCase: FetchTodoUsecase, deleteTodoUseCase: DeleteTodoUsecase, router: AppRouter) {
        self.fetchTodosUseCase = fetchTodosUseCase
        self.deleteTodoUseCase = deleteTodoUseCase
        self.router = router
    }
    
    public func fetchTodos() async {
        isLoading = true
        error = nil
        
        defer {
            isLoading = false
        }
        
        do {
            let todos = try await fetchTodosUseCase.execute()
            self.todos = todos
        } catch {
            self.error = AppError.map(error: error).errorDescription
            self.hasError = true
        }
    }
    
    public func refresh() {
        Task {
            await fetchTodos()
        }
    }
    
    public func deleteTodo(indexset: IndexSet) async {
        guard let index = indexset.first else { return }
        let todo = todos[index]
        isLoading = true
        error = nil
        
        defer {
            isLoading = false
        }
        
        do {
            try await deleteTodoUseCase.execute(id: todo.id)
            self.todos.remove(at: index)
        } catch {
            self.error = AppError.map(error: error).errorDescription
            self.hasError = true
        }
    }
    
    public func showEditView(todo: Todo) {
        router.push(.edit(todo: todo))
    }
    
    public func showAddView() {
        router.push(.add)
    }
    
    public func clearError() {
        hasError = false
        error = nil
    }
}
