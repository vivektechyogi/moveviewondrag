//
//  ContentView.swift
//  moveviewondrag
//
//  Created by Vivek Lalan on 05/08/25.
//
import SwiftUI

struct DraggableFloatingModifier: ViewModifier {
	let padding: CGSize

	@State private var offset: CGSize = .zero
	@GestureState private var dragOffset: CGSize = .zero
	@State private var viewSize: CGSize = .zero
	@State private var hasSetInitialPosition: Bool = false

	func body(content: Content) -> some View {
		GeometryReader { geo in
			let screenSize = geo.size

			let totalOffset = CGSize(
				width: offset.width + dragOffset.width,
				height: offset.height + dragOffset.height
			)

			let halfViewWidth = viewSize.width / 2
			let halfViewHeight = viewSize.height / 2
			let maxX = screenSize.width / 2 - halfViewWidth
			let minX = -maxX
			let maxY = screenSize.height / 2 - halfViewHeight
			let minY = -maxY

			let clampedX = min(max(totalOffset.width, minX), maxX)
			let clampedY = min(max(totalOffset.height, minY), maxY)

			content
				.background(
					GeometryReader { proxy in
						Color.clear
							.onAppear {
								viewSize = proxy.size
								setInitialPositionIfNeeded(screenSize: screenSize)
							}
							.onChange(of: proxy.size) { newSize in
								viewSize = newSize
								setInitialPositionIfNeeded(screenSize: screenSize)
							}
					}
				)
				.position(
					x: screenSize.width / 2 + clampedX,
					y: screenSize.height / 2 + clampedY
				)
				.gesture(
					DragGesture()
						.updating($dragOffset) { value, state, _ in
							state = value.translation
						}
						.onEnded { value in
							let newX = offset.width + value.translation.width
							let newY = offset.height + value.translation.height
							offset.width = min(max(newX, minX), maxX)
							offset.height = min(max(newY, minY), maxY)
						}
				)
		}
	}

	private func setInitialPositionIfNeeded(screenSize: CGSize) {
		guard !hasSetInitialPosition, viewSize != .zero else { return }

		let halfViewWidth = viewSize.width / 2
		let halfViewHeight = viewSize.height / 2

		offset = CGSize(
			width: screenSize.width / 2 - halfViewWidth - padding.width,
			height: screenSize.height / 2 - halfViewHeight - padding.height
		)

		hasSetInitialPosition = true
	}
}


