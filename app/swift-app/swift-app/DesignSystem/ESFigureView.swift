import SwiftUI

// Stick-figure poses matching the design's POSES dictionary.
// Each pose is defined in a 64×64 coordinate space.

enum PoseID: String, Codable, CaseIterable {
    case handstand, pushup, pullup, dip, squat, muscleup, frontlever, hollow
}

struct PoseDef {
    struct Head { let cx, cy, r: CGFloat }
    let head: Head
    let segments: [[CGPoint]]  // each inner array is one connected poly-line
}

enum PoseData {
    static func def(for pose: PoseID) -> PoseDef {
        switch pose {
        case .handstand:
            return PoseDef(head: .init(cx: 32, cy: 46, r: 4.4), segments: [
                [pt(26,53), pt(32,43)],
                [pt(38,53), pt(32,43)],
                [pt(32,41), pt(32,27)],
                [pt(32,27), pt(29,12)],
                [pt(32,27), pt(35,12)],
            ])
        case .pushup:
            return PoseDef(head: .init(cx: 52, cy: 32, r: 4), segments: [
                [pt(48,35), pt(22,40), pt(11,46)],
                [pt(48,35), pt(48,50)],
            ])
        case .pullup:
            return PoseDef(head: .init(cx: 32, cy: 22, r: 3.6), segments: [
                [pt(16,12), pt(48,12)],
                [pt(26,12), pt(32,26)],
                [pt(38,12), pt(32,26)],
                [pt(32,29), pt(32,43)],
                [pt(32,43), pt(27,55)],
                [pt(32,43), pt(37,55)],
            ])
        case .dip:
            return PoseDef(head: .init(cx: 32, cy: 26, r: 3.6), segments: [
                [pt(18,30), pt(26,30)],
                [pt(38,30), pt(46,30)],
                [pt(24,30), pt(30,33)],
                [pt(40,30), pt(34,33)],
                [pt(32,35), pt(32,47)],
                [pt(32,47), pt(28,56)],
                [pt(32,47), pt(36,53)],
            ])
        case .squat:
            return PoseDef(head: .init(cx: 32, cy: 16, r: 4), segments: [
                [pt(32,20), pt(32,36)],
                [pt(32,24), pt(46,24)],
                [pt(32,36), pt(24,46), pt(22,56)],
                [pt(32,36), pt(40,46), pt(42,56)],
            ])
        case .muscleup:
            return PoseDef(head: .init(cx: 32, cy: 13, r: 3.6), segments: [
                [pt(16,22), pt(48,22)],
                [pt(26,22), pt(32,17), pt(38,22)],
                [pt(32,26), pt(32,42)],
                [pt(32,42), pt(27,54)],
                [pt(32,42), pt(37,54)],
            ])
        case .frontlever:
            return PoseDef(head: .init(cx: 9, cy: 30.5, r: 4), segments: [
                [pt(40,11), pt(40,25)],
                [pt(34,12), pt(46,12)],
                [pt(40,25), pt(12,30)],
                [pt(40,25), pt(40,29)],
            ])
        case .hollow:
            return PoseDef(head: .init(cx: 12, cy: 44, r: 4), segments: [
                // hollow uses a curve — approximated here as polyline
                [pt(14,46), pt(23,36), pt(32,34), pt(41,36), pt(50,46)],
                [pt(14,46), pt(6,40)],
                [pt(50,46), pt(58,40)],
            ])
        }
    }

    private static func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }
}

struct ESFigureView: View {
    let pose: PoseID
    var color: Color = ESColor.accent
    var size: CGFloat = 46

    var body: some View {
        Canvas { ctx, canvasSize in
            let scale = canvasSize.width / 64.0
            let def = PoseData.def(for: pose)
            let sw = 4.2 * scale
            let style = StrokeStyle(lineWidth: sw, lineCap: .round, lineJoin: .round)

            // head (filled circle)
            let h = def.head
            let headRect = CGRect(
                x: (h.cx - h.r) * scale,
                y: (h.cy - h.r) * scale,
                width: h.r * 2 * scale,
                height: h.r * 2 * scale
            )
            ctx.fill(Path(ellipseIn: headRect), with: .color(color))

            // body segments
            for seg in def.segments {
                var path = Path()
                guard let first = seg.first else { continue }
                path.move(to: CGPoint(x: first.x * scale, y: first.y * scale))
                for pt in seg.dropFirst() {
                    path.addLine(to: CGPoint(x: pt.x * scale, y: pt.y * scale))
                }
                ctx.stroke(path, with: .color(color), style: style)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack(spacing: 12) {
        ForEach(PoseID.allCases, id: \.self) { pose in
            ESFigureView(pose: pose, size: 46)
                .padding(8)
                .background(ESColor.surfaceMuted)
                .cornerRadius(12)
        }
    }
    .padding()
}
