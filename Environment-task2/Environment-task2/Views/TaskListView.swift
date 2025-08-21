//
//  TaskListView.swift
//  Environment-task2
//
//  Created by Giorgi Amiranashvili on 22.08.25.
//

import SwiftUI

struct TaskListView: View {
    @EnvironmentObject var manager: TaskManager
    
    var body: some View {
        if manager.items.isEmpty {
            PlaceHolderView()
        } else {
            List(manager.items, id: \.self) { item in
                Text(item)
            }
        }
    }
}

struct PlaceHolderView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "square.and.pencil.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundStyle(.blue, .blue.opacity(0.3))
                .shadow(radius: 10)
                .padding(.bottom, 10)
            
            Text("No Tasks Yet")
                .font(.title.bold())
                .foregroundColor(.primary)
            
            Text("Start by adding your task.\nStay productive and organized!")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
        }
    }
}
