//
//  Error.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation

public enum AppError: LocalizedError, Equatable {
    case network(String)
    case firestore(String)
    case validation(String)
    case unknown(String)

    public var errorDescription: String? {
        switch self {
        case .network(let message):
            return "Network error: \(message)"
        case .firestore(let message):
            return "Firestore error: \(message)"
        case .validation(let message):
            return message
        case .unknown(let message):
            return "Unexpected error: \(message)"
        }
    }
}

extension AppError {
    public static func map(error: Error) -> AppError {
        if let appError = error as? AppError {
            return appError
        }

        if let domainError = error as? DomainError {
            switch domainError {
            case .validation(let message):
                return .validation(message)
            case .unknown(let message):
                return .unknown(message)
            }
        }

        let nsError = error as NSError
        if nsError.domain == "FIRFirestoreErrorDomain" {
            return .firestore(nsError.localizedDescription)
        }

        return .unknown(nsError.localizedDescription)
    }
}
