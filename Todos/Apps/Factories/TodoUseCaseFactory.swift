//
//  TodoUseCaseFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public final class TodoUseCaseFactory: UseCaseFactory {
    
    private let repository: RepositoryFactory
    
    init(repository: RepositoryFactory) {
        self.repository = repository
    }
    
    func makefetchTodosUseCase() -> FetchTodoUsecase {
        FetchTodoUsecaseImpl(repository: repository.makeTodoRepository())
    }
    
    func makeAddTodoUseCase() -> CreateTodoUsecase {
        CreateTodoUsecaseImpl(repository: repository.makeTodoRepository())
    }
    
    func makeeditTodoUseCase() -> EditTodoUsecase {
        EditTodoUsecaseImpl(repository: repository.makeTodoRepository())
    }
    
    func makeDeleteTodoUseCase() -> DeleteTodoUsecase {
        DeleteTodoUsecaseImpl(repository: repository.makeTodoRepository())
    }
    
    
}
