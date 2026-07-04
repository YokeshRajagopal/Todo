//
//  AddTodoViewModel.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation
import Combine

@MainActor
class AddTodoViewModel: ObservableObject {
    @Published var todoTitle: String = ""
    @Published var todoDescription: String = ""
    @Published var isLoading: Bool = false
    @Published var isCompleted: Bool = false
    @Published var error: String?
    @Published var hasError: Bool = false
    
    private let addTodoUseCase: CreateTodoUsecase
    private let router: AppRouter
    init(addTodoUseCase: CreateTodoUsecase, router: AppRouter) {
        self.addTodoUseCase = addTodoUseCase
        self.router = router
    }
    
    public func addTodo() async {
        isLoading = true
        error = nil
        
        let todo = Todo(
            id: UUID().uuidString,
            title: todoTitle,
            description: todoDescription,
            isCompleted: isCompleted,
            createdAt: Date()
        )
        
        defer {
            self.isLoading = false
        }
        
        do {
            try await addTodoUseCase.execute(todo: todo)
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
