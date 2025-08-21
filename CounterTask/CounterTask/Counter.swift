//
//  Counter.swift
//  CounterTask
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI

class Counter: ObservableObject {
    @Published var counterValue = 0
    
    func increment() {
        counterValue += 1
    }
    
    func decrement() {
        counterValue -= 1
    }
}
