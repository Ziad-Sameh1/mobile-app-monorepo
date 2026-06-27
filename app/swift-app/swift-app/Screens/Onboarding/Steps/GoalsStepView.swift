import SwiftUI

struct GoalsStepView: View {
    @Binding var goals: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("What are you\ntraining for?")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .lineSpacing(2)
                .padding(.bottom, 6)

            Text("Pick any — we'll recommend skill paths to match.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 22)

            FlowLayout(spacing: 10) {
                ForEach(availableGoals, id: \.self) { goal in
                    let on = goals.contains(goal)
                    Button {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            if on { goals.removeAll { $0 == goal } }
                            else { goals.append(goal) }
                        }
                    } label: {
                        Text(goal)
                            .font(ESFont.sans(14, weight: .semibold))
                            .foregroundColor(on ? Color.white : ESColor.ink)
                            .padding(.vertical, 11)
                            .padding(.horizontal, 16)
                            .background(on ? ESColor.ink : Color.white)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(on ? ESColor.ink : ESColor.border, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }

            if !goals.isEmpty {
                Text("\(goals.count) selected · skip to train everything")
                    .font(ESFont.sans(12)).foregroundColor(ESColor.mutedText)
                    .padding(.top, 14)
            }
        }
    }
}

// Simple left-aligned wrapping layout
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? 0
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                y += rowHeight + spacing
                x = 0
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: maxWidth, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX && x > bounds.minX {
                y += rowHeight + spacing
                x = bounds.minX
                rowHeight = 0
            }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
