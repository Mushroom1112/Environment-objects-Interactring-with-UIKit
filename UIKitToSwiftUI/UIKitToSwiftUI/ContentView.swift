//
//  ContentView.swift
//  UIKitToSwiftUI
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @State private var greetingText = "Hello, from UIKit!"

    var body: some View {
        VStack(spacing: 30) {
            Text("Hello from SwiftUI!")
                .font(.largeTitle.bold())
                .foregroundColor(.purple)
            
            UIKitViewControllerWrapper(labelText: greetingText)
                .frame(height: 150)
                .cornerRadius(15)
                .shadow(color: .gray.opacity(0.5), radius: 8, x: 0, y: 4)
            
            Button("Change Greeting") {
                let greetings = ["Hi there!", "Welcome!", "Howdy!", "Hello again!"]
                let newGreeds = greetings.filter { $0 != greetingText }
                greetingText = newGreeds.randomElement() ?? "Hello!"
            }
            .font(.headline)
            .padding()
            .background(Color.purple.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .background(Color(.systemGray6))
    }
}

struct UIKitViewControllerWrapper: UIViewControllerRepresentable {
    var labelText: String

    func makeUIViewController(context: Context) -> MyUIKitViewController {
        return MyUIKitViewController()
    }

    func updateUIViewController(_ uiViewController: MyUIKitViewController, context: Context) {
        uiViewController.updateLabel(text: labelText)
    }
}


#Preview {
    ContentView()
}
