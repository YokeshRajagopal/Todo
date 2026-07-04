//
//  UseCaseFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

protocol UseCaseFactory {
    func makefetchTodosUseCase() -> FetchTodoUsecase
    func makeAddTodoUseCase() -> CreateTodoUsecase
    func makeeditTodoUseCase() -> EditTodoUsecase
    func makeDeleteTodoUseCase() -> DeleteTodoUsecase
}
