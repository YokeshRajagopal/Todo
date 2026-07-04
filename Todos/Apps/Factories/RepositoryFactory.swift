//
//  RepositoryFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol RepositoryFactory {
    func makeTodoRepository() -> TodoRepository
}
