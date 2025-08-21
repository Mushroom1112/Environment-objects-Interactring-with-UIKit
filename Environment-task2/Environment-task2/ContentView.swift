//
//  ContentView.swift
//  Environment-task2
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var taskManager = TaskManager()
    
    var body: some View {
        TabView {
            Tab("Tasks", systemImage: "list.bullet") {
                TaskListView()
            }
            Tab("Add", systemImage: "plus.circle") {
                AddTaskView()
            }
            Tab("Remove", systemImage: "minus.circle") {
                RemoveTaskView()
            }
        }
        .environmentObject(taskManager)
    }
}


#Preview {
    ContentView()
}
