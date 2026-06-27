import SwiftUI

struct RadarChartView: View {
    let stats: AttributeStats
    private let labels = ["Strength", "Power", "Control", "Mobility", "Endurance"]
    private let cx: Double = 120
    private let cy: Double = 110
    private let radius: Double = 82

    var body: some View {
        Canvas { ctx, _ in
            // grid rings
            for frac in [1.0, 0.66, 0.33] {
                var ring = Path()
                let pts = ringPoints(frac: frac)
                ring.move(to: pts[0])
                pts.dropFirst().forEach { ring.addLine(to: $0) }
                ring.closeSubpath()
                ctx.stroke(ring, with: .color(ESColor.border), lineWidth: 1)
            }

            // axes
            for i in 0..<5 {
                let tip = point(frac: 1, index: i)
                var axis = Path()
                axis.move(to: CGPoint(x: cx, y: cy))
                axis.addLine(to: tip)
                ctx.stroke(axis, with: .color(ESColor.border), lineWidth: 1)
            }

            // data polygon
            let values = [
                Double(stats.strength),
                Double(stats.power),
                Double(stats.control),
                Double(stats.mobility),
                Double(stats.endurance),
            ]
            var poly = Path()
            let dataPts = values.enumerated().map { i, v in point(frac: v / 100, index: i) }
            poly.move(to: dataPts[0])
            dataPts.dropFirst().forEach { poly.addLine(to: $0) }
            poly.closeSubpath()
            ctx.fill(poly, with: .color(ESColor.accent.opacity(0.18)))
            ctx.stroke(poly, with: .color(ESColor.accent), style: StrokeStyle(lineWidth: 2, lineJoin: .round))

            // data dots
            for (i, v) in values.enumerated() {
                let p = point(frac: v / 100, index: i)
                let dot = Path(ellipseIn: CGRect(x: p.x - 3, y: p.y - 3, width: 6, height: 6))
                ctx.fill(dot, with: .color(ESColor.accent))
            }
        }
        .overlay(labelsOverlay)
        .frame(width: 280, height: 220)
    }

    private var labelsOverlay: some View {
        GeometryReader { _ in
            ForEach(Array(labels.enumerated()), id: \.offset) { i, label in
                let p = point(frac: 1.18, index: i)
                Text(label)
                    .font(ESFont.sans(10.5, weight: .semibold))
                    .foregroundColor(ESColor.mutedText)
                    .multilineTextAlignment(textAlignment(index: i))
                    .position(x: p.x, y: p.y)
            }
        }
    }

    private func textAlignment(index: Int) -> TextAlignment {
        let p = point(frac: 1, index: index)
        if p.x > cx + 4 { return .leading }
        if p.x < cx - 4 { return .trailing }
        return .center
    }

    private func point(frac: Double, index: Int) -> CGPoint {
        let angle = (-90 + 72 * Double(index)) * Double.pi / 180
        return CGPoint(
            x: cx + cos(angle) * radius * frac,
            y: cy + sin(angle) * radius * frac
        )
    }

    private func ringPoints(frac: Double) -> [CGPoint] {
        (0..<5).map { point(frac: frac, index: $0) }
    }
}
