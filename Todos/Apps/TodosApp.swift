//
//  TodosApp.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import SwiftUI
import FirebaseCore

@main
struct TodosApp: App {
    
    private let container = AppContainer()
    
    init() {
        FirebaseConfiguration.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: container.viewModel.makeTodoListViewModel(), appRoute: container.router, viewModelFactory: container.viewModel)
        }
    }
}
