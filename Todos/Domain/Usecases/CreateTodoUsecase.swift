//
//  CreateTodoUsecase.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol CreateTodoUsecase {
    func execute(todo: Todo) async throws
}

final class CreateTodoUsecaseImpl: CreateTodoUsecase {
    
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(todo: Todo) async throws {
        guard !todo.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw DomainError.validation("Todo title must not be empty.")
        }
        
        try await repository.addTodo(todo)
    }
    
}
