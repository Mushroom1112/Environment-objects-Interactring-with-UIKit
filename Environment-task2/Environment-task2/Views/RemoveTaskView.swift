//
//  RemoveTaskView.swift
//  Environment-task2
//
//  Created by Giorgi Amiranashvili on 22.08.25.
//

import SwiftUI

struct RemoveTaskView: View {
    @EnvironmentObject var manager: TaskManager
    @State private var indexToRemove: String = ""
    @State private var isValidTyped: Bool = false
    @State private var isRemoved: Bool = false
    
    var body: some View {
        VStack {
            TextField("Enter index to remove", text: $indexToRemove)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button("Index to Remove") {
                if let index = Int(indexToRemove), manager.removeTask(at: index - 1) {
                    indexToRemove = ""
                    isRemoved = true
                } else {
                    indexToRemove = ""
                    isValidTyped = true
                }
            }
            .buttonStyle(.borderedProminent)
            .alert("Invalid Index", isPresented: $isValidTyped) {
                Button("OK", role: .cancel, action: { })
            } message: {
                Text("Type Valid Number")
            }
            .alert("Task Removed", isPresented: $isRemoved) {
                Button("OK", role: .cancel, action: { })
            }
        }
    }
}
