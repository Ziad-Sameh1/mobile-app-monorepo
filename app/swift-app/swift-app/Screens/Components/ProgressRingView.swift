import SwiftUI

struct ProgressRingView: View {
    let fraction: Double
    var ringSize: CGFloat = 82
    var lineWidth: CGFloat = 7
    var foreground: Color = ESColor.accent
    var background: Color = ESColor.inputBg
    var content: AnyView

    var body: some View {
        ZStack {
            Circle()
                .stroke(background, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: fraction)
                .stroke(foreground, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.8), value: fraction)
            content
                .frame(width: ringSize - lineWidth * 2 - 22,
                       height: ringSize - lineWidth * 2 - 22)
                .clipShape(Circle())
        }
        .frame(width: ringSize, height: ringSize)
    }
}
