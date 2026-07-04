//
//  TodoViewModelFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//


//
//  TodoViewModelFactory.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public final class TodoViewModelFactory: ViewModelFactory {
    
    private let useCaseFactory: UseCaseFactory
    private let router: AppRouter
    
    init(useCaseFactory: UseCaseFactory, router: AppRouter) {
        self.useCaseFactory = useCaseFactory
        self.router = router
    }
    
    func makeTodoListViewModel() -> TodoListViewModel {
        TodoListViewModel(fetchTodosUseCase: useCaseFactory.makefetchTodosUseCase(), deleteTodoUseCase: useCaseFactory.makeDeleteTodoUseCase(), router: router)
    }
    
    func makeEditTodoViewModel(todo: Todo) -> EditTodoViewModel {
        EditTodoViewModel(todo: todo, editTodoUsecase: useCaseFactory.makeeditTodoUseCase(), deleteTodoUseCase: useCaseFactory.makeDeleteTodoUseCase(), router: router)
    }
    
    func makeAddTodoViewModel() -> AddTodoViewModel {
        AddTodoViewModel(addTodoUseCase: useCaseFactory.makeAddTodoUseCase(), router: router)
    }
}
