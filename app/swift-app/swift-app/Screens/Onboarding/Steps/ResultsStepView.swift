import SwiftUI

struct ResultsStepView: View {
    let name: String
    let stats: AttributeStats
    let goals: [String]

    private var recommended: [(name: String, stat: String, pose: PoseID)] {
        var paths: [(String, String, PoseID)] = []
        if goals.contains("Handstand") || goals.contains("Front lever") || goals.isEmpty {
            paths.append(("Handstand", "Control", .handstand))
        }
        if goals.contains("First pull-up") || goals.contains("Muscle-up") || goals.isEmpty {
            paths.append(("Pull-up strength", "Strength", .pullup))
        }
        if goals.contains("Front lever") || goals.isEmpty {
            paths.append(("Front lever", "Control", .frontlever))
        }
        if goals.contains("Muscle-up") {
            paths.append(("Muscle-up", "Power", .muscleup))
        }
        if paths.isEmpty {
            paths = [
                ("Handstand", "Control", .handstand),
                ("Pull-up strength", "Strength", .pullup),
                ("Front lever", "Control", .frontlever),
            ]
        }
        return Array(paths.prefix(3))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(spacing: 4) {
                Text("▸ SYSTEM CALIBRATED")
                    .font(ESFont.mono(11, weight: .semibold))
                    .foregroundColor(ESColor.blue)
                    .tracking(1.6)
                Text("Welcome, \(name)")
                    .font(ESFont.serif(28, weight: .bold))
                    .foregroundColor(ESColor.ink)
                    .tracking(-0.28)
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, 22)

            // Rank + Level
            HStack(spacing: 12) {
                statBox(label: "Rank") {
                    Text("E")
                        .font(ESFont.serif(38, weight: .bold))
                        .foregroundColor(ESColor.muted)
                }
                statBox(label: "Level") {
                    Text("1")
                        .font(ESFont.serif(38, weight: .bold))
                        .foregroundColor(ESColor.ink)
                }
            }
            .padding(.bottom, 18)

            // Radar
            VStack(spacing: 6) {
                Text("Your stats")
                    .font(ESFont.sans(12, weight: .bold))
                    .foregroundColor(ESColor.muted)
                    .kerning(0.8)
                    .textCase(.uppercase)
                RadarChartView(stats: stats)
                    .frame(maxWidth: .infinity)
            }
            .padding(16)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(ESColor.border, lineWidth: 1))
            .padding(.bottom, 18)

            Text("Recommended paths")
                .font(ESFont.sans(12, weight: .bold))
                .foregroundColor(ESColor.muted)
                .kerning(0.8)
                .textCase(.uppercase)
                .padding(.bottom, 12)

            VStack(spacing: 10) {
                ForEach(recommended, id: \.name) { item in
                    HStack(spacing: 13) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(ESColor.surfaceMuted)
                                .frame(width: 42, height: 42)
                            ESFigureView(pose: item.pose, color: ESColor.accent, size: 26)
                        }
                        VStack(alignment: .leading, spacing: 1) {
                            Text(item.name).font(ESFont.serif(16, weight: .semibold)).foregroundColor(ESColor.ink)
                            Text(item.stat).font(ESFont.sans(12)).foregroundColor(ESColor.mutedText)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 15)
                    .padding(.vertical, 13)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(ESColor.border, lineWidth: 1))
                }
            }
            .padding(.bottom, 20)

            // Privacy note
            HStack(alignment: .top, spacing: 9) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 13))
                    .foregroundColor(ESColor.muted)
                    .padding(.top, 1)
                Text("Your progress saves on this device. No account needed — back up & compete anytime in Settings.")
                    .font(ESFont.sans(13))
                    .foregroundColor(ESColor.mutedText)
                    .lineSpacing(3)
            }
            .padding(14)
            .background(ESColor.surfaceMuted)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    @ViewBuilder
    private func statBox<C: View>(label: String, content: () -> C) -> some View {
        VStack(spacing: 4) {
            Text(label).font(ESFont.sans(10, weight: .regular)).foregroundColor(ESColor.muted).kerning(1).textCase(.uppercase)
            content()
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))
    }
}
