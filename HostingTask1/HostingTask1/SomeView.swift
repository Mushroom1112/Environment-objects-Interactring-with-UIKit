//
//  SomeView.swift
//  HostingTask1
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import SwiftUI

struct SomeView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            Text("Hello from SwiftUI 🎉")
                .font(.title)
            
            Button("Go Back") {
                dismiss()
            }
            .padding()
            .buttonStyle(.borderedProminent)
            .cornerRadius(12)
        }
    }
}
