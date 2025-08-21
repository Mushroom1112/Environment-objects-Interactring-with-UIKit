//
//  TaskManager.swift
//  Environment-task2
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI

class TaskManager: ObservableObject {
    @Published var items: [String] = []
    
    func addTask(_ task: String) {
        guard !task.isEmpty else { return }
        items.append(task)
    }
    
    func removeTask(at index: Int) -> Bool {
        guard items.indices.contains(index) else { return false }
        items.remove(at: index)
        return true
    }
}
