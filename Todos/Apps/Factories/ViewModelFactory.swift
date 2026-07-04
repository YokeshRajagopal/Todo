//
//  ViewModelFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol ViewModelFactory {
    func makeTodoListViewModel() -> TodoListViewModel
    func makeEditTodoViewModel(todo: Todo) -> EditTodoViewModel
    func makeAddTodoViewModel() -> AddTodoViewModel
}
