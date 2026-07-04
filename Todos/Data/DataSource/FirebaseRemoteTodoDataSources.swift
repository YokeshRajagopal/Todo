//
//  FirebaseRemoteTodoDataSources.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import Foundation
import FirebaseFirestore

public final class FirebaseRemoteTodoDataSources: RemoteTodoDatasources {
    private let firestore: Firestore
    private let collectionName = "todos"
    
    public init(firestore: Firestore) {
        self.firestore = firestore
    }
    
    public func fetchTodo() async throws -> [TodoDTO] {
        let querysnapshot = try await firestore.collection(collectionName).order(by: "createdAt", descending: true).getDocuments()
        return try querysnapshot.documents.map { document in
            try document.data(as: TodoDTO.self)
        }
    }
    
    public func createTodo(_ todo: TodoDTO) async throws {
        let document = firestore.collection(collectionName).document(todo.id)
        try document.setData(from: todo)
    }
    
    public func editTodo(_ todo: TodoDTO) async throws {
        let document = firestore.collection(collectionName).document(todo.id)
        try document.setData(from: todo, merge: true)
    }
    
    public func deleteTodo(id: String) async throws {
        try await firestore.collection(collectionName).document(id).delete()
    }
    
    
}
