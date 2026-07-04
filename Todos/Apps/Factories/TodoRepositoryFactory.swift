//
//  TodoRepositoryFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public final class TodoRepositoryFactory: RepositoryFactory {
    private let todoRepository: TodoRepository
    
    init(todoRepository: TodoRepository) {
        self.todoRepository = todoRepository
    }
    
    func makeTodoRepository() -> TodoRepository {
        todoRepository
    }
}
