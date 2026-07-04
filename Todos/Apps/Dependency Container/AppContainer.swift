//
//  AppContainer.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation
import FirebaseCore
import FirebaseFirestore

public final class AppContainer {
    let repository: RepositoryFactory
    let useCase: UseCaseFactory
    let viewModel: ViewModelFactory
    let router: AppRouter
    let firestore: Firestore
    
    init() {
        FirebaseConfiguration.configure()
        self.firestore = Firestore.firestore()
        self.router = AppRouter()
        let dataSource = FirebaseRemoteTodoDataSources(firestore: firestore)
        let todoRepository = TodoRepositoryImp(remoteDataSource: dataSource)
        self.repository = TodoRepositoryFactory(todoRepository: todoRepository)
        self.useCase = TodoUseCaseFactory(repository: repository)
        self.viewModel = TodoViewModelFactory(useCaseFactory: useCase, router: router)
    }
}
