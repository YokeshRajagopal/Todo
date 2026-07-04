//
//  EditTodoViewModel.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation
import Combine

@MainActor
class EditTodoViewModel: ObservableObject {
    @Published var todoTitle: String
    @Published var todoDescription: String
    @Published var isCompleted: Bool
    @Published var isLoading: Bool = false
    @Published var error: String?
    @Published var hasError: Bool = false
    
    private let todoCreatedAt: Date
    private let todoId: String
    
    private var editTodoUsecase: EditTodoUsecase
    private var deleteTodoUseCase: DeleteTodoUsecase
    private var router: AppRouter
    
    init (
        todo: Todo,
        editTodoUsecase: EditTodoUsecase,
        deleteTodoUseCase: DeleteTodoUsecase,
        router: AppRouter
    ) {
        
        self.todoId = todo.id
        self.todoTitle = todo.title
        self.todoDescription = todo.description
        self.isCompleted = todo.isCompleted
        self.todoCreatedAt = todo.createdAt
        
        self.editTodoUsecase = editTodoUsecase
        self.deleteTodoUseCase = deleteTodoUseCase
        self.router = router
    }
    
    public func editTodo() async {
        isLoading = true
        error = nil
        
        let todo = Todo(
            id: todoId,
            title: todoTitle,
            description: todoDescription,
            isCompleted: isCompleted,
            createdAt: todoCreatedAt
        )
        
        defer {
            isLoading = false
        }
        
        do {
            try await editTodoUsecase.execute(todo: todo)
            self.backView()
        } catch {
            self.error = AppError.map(error: error).errorDescription
            self.hasError = true
        }
    }
    
    public func deleteTodo() async {
        isLoading = true
        error = nil
        
        defer {
            isLoading = false
        }
        
        do {
            try await deleteTodoUseCase.execute(id: self.todoId)
            self.backView()
        } catch {
            self.error = AppError.map(error: error).errorDescription
            self.hasError = true
        }
    }
    
    public func backView() {
        router.pop()
    }
    
    public func clearError() {
        hasError = false
        error = nil
    }
}
