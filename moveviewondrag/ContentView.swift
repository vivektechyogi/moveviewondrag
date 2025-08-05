//
//  ContentView.swift
//  moveviewondrag
//
//  Created by Vivek Lalan on 05/08/25.
//

import SwiftUI

struct ContentView: View {
	var body: some View {
		HStack {
			Text("Drag Me")
				.padding()
				.background(Color.blue)
				.foregroundColor(.white)
				.cornerRadius(10)

			Text("Drag Me")
				.padding()
				.background(Color.blue)
				.foregroundColor(.white)
				.cornerRadius(10)
		}
		.frame(height: 80)
		.draggableFloating()
	}
}

#Preview {
	ContentView()
}
