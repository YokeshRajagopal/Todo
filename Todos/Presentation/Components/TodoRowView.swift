//
//  TodoRowView.swift
//  Todos
//
//  Created by Ram on 03/07/26.
//

import SwiftUI

struct TodoRowView: View {
    
    let todo: Todo
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(todo.title)
                    .font(.system(size: 18, weight: .heavy))
                Text(todo.description)
                    .font(Font.system(size: 14, weight: .regular))
            }
            
            Spacer()
            
            Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(todo.isCompleted ? Color.green : Color.gray)
        }
        .padding()
    }
}

#Preview {
    TodoRowView(todo: Todo(id: "ruyfeu", title: "sample title", description: "sample Description", isCompleted: false, createdAt: Date()))
}
