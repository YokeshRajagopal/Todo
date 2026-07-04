//
//  TodoRepository.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol TodoRepository {
    func fetchTodos() async throws -> [Todo]
    func addTodo(_ todo: Todo) async throws
    func deleteTodo(id: String) async throws
    func editTodo(_ todo: Todo) async throws
}
