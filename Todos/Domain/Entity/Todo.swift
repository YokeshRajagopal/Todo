//
//  Todo.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation

public struct Todo: Identifiable, Equatable, Hashable {
    public let id: String
    public let title: String
    public let description: String
    public let isCompleted: Bool
    public let createdAt: Date
    
    init(
        id: String,
        title: String,
        description: String,
        isCompleted: Bool,
        createdAt: Date
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
    
}
