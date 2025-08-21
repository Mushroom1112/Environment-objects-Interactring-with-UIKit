//
//  ContentView.swift
//  CounterTask
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var counter = Counter()
    
    var body: some View {
        VStack(spacing: 20) {
            CounterDisplayView()
            IncrementCounterView()
            DecrementCounterView()
        }
        .environmentObject(counter)
    }
}

struct IncrementCounterView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button("Increment") {
            counter.increment()
        }
        .buttonStyle(.borderedProminent)
    }
}

struct DecrementCounterView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button("Decrement") {
            counter.decrement()
        }
        .buttonStyle(.borderedProminent)
    }
}

struct CounterDisplayView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
            Text("\(counter.counterValue)")
                .font(.largeTitle)
                .foregroundStyle(Color.mint)
                .padding()
                .background(
                    Circle()
                        .fill(Color.pink)
                )
    }
}


#Preview {
    ContentView()
        .environmentObject(Counter())
}
