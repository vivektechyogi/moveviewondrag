//
//  Extension.swift
//  moveviewondrag
//
//  Created by Vivek Lalan on 05/08/25.
//


import SwiftUI

extension View {
	func draggableFloating(padding: CGSize = CGSize(width: 16, height: 60)) -> some View {
		modifier(DraggableFloatingModifier(padding: padding))
	}
}
