//
//  EditTodoView.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import SwiftUI

struct EditTodoView: View {
    @StateObject var viewModel: EditTodoViewModel
    @ObservedObject var router: AppRouter
    
    public init(viewModel: EditTodoViewModel, router: AppRouter) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.router = router
    }
    
    var body: some View {
        Form {
            Section("Title") {
                TextField("Enter Title", text: $viewModel.todoTitle)
            }
            
            Section("Description") {
                TextField("Enter Description", text: $viewModel.todoDescription)
            }
            
            Section() {
                Toggle("Completed", isOn: $viewModel.isCompleted)
            }
            
            Button {
                Task {
                    await viewModel.editTodo()
                }
            } label: {
                HStack {
                    Spacer()
                    Text("Update")
                    Spacer()
                }
                .foregroundColor(.white)
                .padding()
                .background(viewModel.todoTitle.isEmpty ? .gray : .blue)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .disabled(viewModel.todoTitle.isEmpty)
            
            Button {
                Task {
                    await viewModel.deleteTodo()
                }
            } label: {
                HStack {
                    Spacer()
                    Text("Delete")
                    Spacer()
                }
                .foregroundColor(.white)
                .padding()
                .background(.red)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            Button {
                viewModel.backView()
            } label: {
                HStack {
                    Spacer()
                    Text("Cancel")
                    Spacer()
                }
                .foregroundColor(.black)
                .padding()
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .border(.black, width: 0.5)
            }
        }
        .navigationTitle("Add Todo")
        .alert(
            "Error",
            isPresented: Binding(
                get: { viewModel.hasError },
                set: { if !$0 { viewModel.clearError() } }
            )
        ) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.error ?? "An unknown error occurred.")
        }
    }
}
