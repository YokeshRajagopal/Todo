//
//  DeleteTodoUsecase.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol DeleteTodoUsecase {
    func execute(id: String) async throws
}

final class DeleteTodoUsecaseImpl: DeleteTodoUsecase {
    
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(id: String) async throws {
        try await repository.deleteTodo(id: id)
    }
    
}
