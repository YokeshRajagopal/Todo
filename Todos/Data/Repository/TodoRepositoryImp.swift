//
//  TodoRepositoryImp.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public class TodoRepositoryImp: TodoRepository {
    
    private let remoteDataSource: RemoteTodoDatasources
    
    public init(remoteDataSource: RemoteTodoDatasources) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchTodos() async throws -> [Todo] {
        let dtos = try await remoteDataSource.fetchTodo()
        return dtos.map { TodoMapper.mapToDomin($0) }
    }
    
    func addTodo(_ todo: Todo) async throws {
        let dto = TodoMapper.mapToDTO(todo)
        try await remoteDataSource.createTodo(dto)
    }
    
    func deleteTodo(id: String) async throws {
        try await remoteDataSource.deleteTodo(id: id)
    }
    
    func editTodo(_ todo: Todo) async throws {
        let dto = TodoMapper.mapToDTO(todo)
        try await remoteDataSource.editTodo(dto)
    }
}
