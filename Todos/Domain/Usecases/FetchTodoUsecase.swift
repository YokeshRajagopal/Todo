//
//  FetchTodoUsecase.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol FetchTodoUsecase {
    func execute() async throws -> [Todo]
}

final class FetchTodoUsecaseImpl: FetchTodoUsecase {
    
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [Todo]{
        try await repository.fetchTodos()
    }
    
}
