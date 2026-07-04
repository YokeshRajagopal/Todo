//
//  TodoMapper.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation
import FirebaseFirestore

public enum TodoMapper {
    public static func mapToDomin(_ dto: TodoDTO) -> Todo {
        Todo(
            id: dto.id,
            title: dto.title,
            description: dto.description,
            isCompleted: dto.isCompleted,
            createdAt: dto.createdAt.dateValue()
        )
    }
    
    public static func mapToDTO(_ entity: Todo) -> TodoDTO {
        TodoDTO(
            id: entity.id,
            title: entity.title,
            description: entity.description,
            isCompleted: entity.isCompleted,
            createdAt: Timestamp(date: entity.createdAt)
        )
    }
}
