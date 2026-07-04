//
//  AppRouter.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import Foundation
import Combine

@MainActor
final class AppRouter: ObservableObject {
    @Published public var route: [AppRoute] = []
    
    public init() {}
    
    public func push(_ route: AppRoute) {
        self.route.append(route)
    }
    
    public func pop() {
        _ = route.popLast()
    }
    
    public func popToRoot() {
        route.removeAll()
    }
}
