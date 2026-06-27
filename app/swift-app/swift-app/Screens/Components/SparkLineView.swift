import SwiftUI

struct SparkLineView: View {
    let values: [Int]
    var color: Color = ESColor.accent
    var width: CGFloat = 56
    var height: CGFloat = 22

    var body: some View {
        Canvas { ctx, size in
            guard values.count > 1 else { return }
            let minV = Double(values.min() ?? 0)
            let maxV = Double(values.max() ?? 1)
            let range = max(maxV - minV, 1)
            let step = size.width / Double(values.count - 1)

            var path = Path()
            for (i, v) in values.enumerated() {
                let x = Double(i) * step
                let y = size.height - ((Double(v) - minV) / range) * (size.height - 4) - 2
                if i == 0 { path.move(to: CGPoint(x: x, y: y)) }
                else { path.addLine(to: CGPoint(x: x, y: y)) }
            }
            ctx.stroke(path, with: .color(color), style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
        }
        .frame(width: width, height: height)
    }
}
