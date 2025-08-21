//
//  AddTaskView.swift
//  Environment-task2
//
//  Created by Giorgi Amiranashvili on 22.08.25.
//

import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var manager: TaskManager
    @State var newTask: String = ""
    @State var confirmed: Bool = false
    
    var body: some View {
        VStack {
            TextField("Type new task here", text: $newTask)
                .textFieldStyle(.roundedBorder)
                .padding()
                .autocorrectionDisabled()
            
            Button("Confirm Task") {
                manager.addTask(newTask)
                newTask = ""
                confirmed = true
            }
            .buttonStyle(.borderedProminent)
            .disabled(newTask.isEmpty)
            .alert("New Task Added", isPresented: $confirmed) {
                Button("OK", role: .cancel, action: { })
            }
        }
    }
}
