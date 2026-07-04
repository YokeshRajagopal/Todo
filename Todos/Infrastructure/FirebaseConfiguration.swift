//
//  FirebaseConfiguration.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import FirebaseCore

public final class FirebaseConfiguration {
    private static var hasConfigured = false

    static func configure() {
        guard !hasConfigured else { return }

        FirebaseApp.configure()
        hasConfigured = true
    }
}
