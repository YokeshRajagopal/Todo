//
//  DomainError.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public enum DomainError: Error, Equatable {
    case validation(String)
    case unknown(String)
}
