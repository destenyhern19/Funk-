//
//  ContentView.swift
//  Funk!
//
//  Created by HERNANDEZ, DESTENY on 11/20/26.
//

import SwiftUI

struct ContentView: View {
    // State variable to track the currently displayed symbol name
    @State private var imageName = ""

    var body: some View {
        VStack(spacing: 20) {
            // Title text at the top
            Text("Who Brings the Funk?")
                .font(.largeTitle)
                .bold()

            // Three buttons in a horizontal line with border prominent style
            HStack(spacing: 15) {
                Button("Earth") {
                    imageName = "globe"
                }
                .buttonStyle(.borderedProminent)

                Button("Wind") {
                    imageName = "wind"
                }
                .buttonStyle(.borderedProminent)

                Button("Fire") {
                    imageName = "flame"
                }
                .buttonStyle(.borderedProminent)
            }

            // Image view that resizes and maintains aspect ratio, taking up available space
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

