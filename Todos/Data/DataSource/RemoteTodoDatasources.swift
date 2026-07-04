//
//  RemoteTodoDatasources.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public protocol RemoteTodoDatasources {
    func fetchTodo() async throws -> [TodoDTO]
    func createTodo(_ todo: TodoDTO) async throws
    func editTodo(_ todo: TodoDTO) async throws
    func deleteTodo(id: String) async throws
}
