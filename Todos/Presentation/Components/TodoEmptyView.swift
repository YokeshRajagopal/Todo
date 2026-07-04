//
//  TodoEmptyView.swift
//  Todos
//
//  Created by Ram on 04/07/26.
//

import SwiftUI

struct TodoEmptyView: View {
    
    let image: String
    let title: String
    let description: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: image)
                .font(.largeTitle)
            
            Text(title)
                .font(.headline)
            
            Text(description)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.secondary)
        }
    }
}

#Preview {
    TodoEmptyView(image: "checklist", title: "No Data", description: "Tap + to add Todos")
}
