//
//  AppRoute.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation

public enum AppRoute: Hashable {
    case todolist
    case add
    case edit(todo: Todo)
}
