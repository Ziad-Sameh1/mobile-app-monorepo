import SwiftUI

struct UnlockView: View {
    @EnvironmentObject var appState: AppState
    @State private var appeared = false

    private let statGains: [(name: String, delta: String, fraction: Double)] = [
        ("Control",  "+8", 0.76),
        ("Power",    "+5", 0.52),
        ("Mobility", "+4", 0.61),
    ]

    private let newSkills: [(name: String, pose: PoseID)] = [
        ("Muscle-up",    .muscleup),
        ("Front lever",  .frontlever),
    ]

    var body: some View {
        ZStack {
            Color.black.opacity(0.34).ignoresSafeArea()
                .background(Material.ultraThin)

            VStack(spacing: 0) {
                Spacer()
                sheet
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .onAppear { withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) { appeared = true } }
    }

    private var sheet: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                // Drag handle
                Capsule().fill(ESColor.border).frame(width: 38, height: 4).padding(.top, 14)

                // Header
                VStack(spacing: 14) {
                    Text("▸ THE SYSTEM")
                        .font(ESFont.mono(11, weight: .semibold)).foregroundColor(ESColor.blue).tracking(1.8)
                    Text("SKILL UNLOCKED")
                        .font(ESFont.serif(30, weight: .bold)).foregroundColor(ESColor.ink).tracking(-0.6)
                }
                .padding(.top, 8)
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(0.1), value: appeared)

                // Figure
                ZStack {
                    RoundedRectangle(cornerRadius: 28)
                        .fill(RadialGradient(colors: [ESColor.blue.opacity(0.14), Color(hex: "F0EEE6").opacity(0.6)],
                                            center: .init(x: 0.5, y: 0.45), startRadius: 0, endRadius: 100))
                        .overlay(
                            Canvas { ctx, size in
                                let spacing: CGFloat = 13
                                var path = Path()
                                var x = spacing
                                while x < size.width { path.move(to: CGPoint(x: x, y: 0)); path.addLine(to: CGPoint(x: x, y: size.height)); x += spacing }
                                var y = spacing
                                while y < size.height { path.move(to: CGPoint(x: 0, y: y)); path.addLine(to: CGPoint(x: size.width, y: y)); y += spacing }
                                ctx.stroke(path, with: .color(Color(hex: "D9E3F7").opacity(0.4)), lineWidth: 1)
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 28))
                        )
                    FloatingFigureView(pose: .handstand, size: 130, color: ESColor.blue)
                }
                .frame(width: 200, height: 200)
                .padding(.vertical, 22)
                .scaleEffect(appeared ? 1 : 0.7)
                .opacity(appeared ? 1 : 0)
                .animation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.5), value: appeared)

                // Skill name
                VStack(spacing: 3) {
                    Text("Handstand").font(ESFont.serif(26, weight: .bold)).foregroundColor(ESColor.ink)
                    Text("You can hold a freestanding handstand.").font(ESFont.sans(13.5)).foregroundColor(ESColor.mutedText)
                }
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(0.7), value: appeared)
                .padding(.bottom, 22)

                // Level + Rank
                HStack(spacing: 12) {
                    rewardBox {
                        VStack(spacing: 2) {
                            Text("Level").font(ESFont.sans(10, weight: .regular)).foregroundColor(ESColor.muted).kerning(1).textCase(.uppercase)
                            HStack(alignment: .lastTextBaseline, spacing: 4) {
                                Text("\(appState.userProgress.level)").font(ESFont.serif(28, weight: .bold)).foregroundColor(ESColor.ink)
                                Text("▲1").font(ESFont.sans(15, weight: .semibold)).foregroundColor(ESColor.blue)
                            }
                        }
                    }
                    rewardBox {
                        VStack(spacing: 2) {
                            Text("Rank").font(ESFont.sans(10, weight: .regular)).foregroundColor(ESColor.muted).kerning(1).textCase(.uppercase)
                            HStack(alignment: .lastTextBaseline, spacing: 4) {
                                Text("D").font(ESFont.serif(28, weight: .bold)).foregroundColor(ESColor.ink)
                                Text("→ C").font(ESFont.sans(15, weight: .semibold)).foregroundColor(ESColor.muted)
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(0.85), value: appeared)
                .padding(.bottom, 14)

                // Stat gains
                VStack(spacing: 0) {
                    ForEach(Array(statGains.enumerated()), id: \.offset) { i, g in
                        HStack(spacing: 12) {
                            Text(g.name).font(ESFont.sans(13.5, weight: .medium)).foregroundColor(ESColor.ink)
                            Spacer()
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4).fill(ESColor.inputBg).frame(height: 6)
                                    RoundedRectangle(cornerRadius: 4).fill(ESColor.blue).frame(width: geo.size.width * g.fraction, height: 6)
                                }
                            }
                            .frame(width: 96, height: 6)
                            Text(g.delta).font(ESFont.mono(12.5, weight: .bold)).foregroundColor(ESColor.blue).frame(width: 34, alignment: .trailing)
                        }
                        .padding(.vertical, 10)
                        if i < statGains.count - 1 { Divider() }
                    }
                }
                .padding(.horizontal, 16)
                .background(.white.opacity(0.7))
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))
                .padding(.horizontal, 24)
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(1.0), value: appeared)
                .padding(.bottom, 18)

                // New skills
                VStack(spacing: 10) {
                    Text("New skills revealed")
                        .font(ESFont.sans(11, weight: .bold)).foregroundColor(ESColor.muted)
                        .kerning(1).textCase(.uppercase)
                    HStack(spacing: 10) {
                        ForEach(newSkills, id: \.name) { item in
                            HStack(spacing: 8) {
                                ESFigureView(pose: item.pose, color: ESColor.blue, size: 22)
                                Text(item.name).font(ESFont.serif(14, weight: .semibold)).foregroundColor(ESColor.ink)
                            }
                            .padding(.horizontal, 14).padding(.vertical, 9)
                            .background(ESColor.blue.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 13))
                            .overlay(RoundedRectangle(cornerRadius: 13).stroke(ESColor.blue.opacity(0.22), lineWidth: 1))
                        }
                    }
                }
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(1.15), value: appeared)
                .padding(.bottom, 18)

                // Continue
                Button { appState.closeUnlock() } label: {
                    Text("Continue").font(ESFont.sans(16, weight: .semibold)).foregroundColor(.white)
                        .frame(maxWidth: .infinity).frame(height: 54)
                        .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 24)
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 8)
                .animation(.easeOut(duration: 0.5).delay(1.3), value: appeared)
                .padding(.bottom, 30)
            }
        }
        .background(Color.white.opacity(0.92))
        .background(Material.thin)
        .clipShape(RoundedRectangle(cornerRadius: 34))
        .overlay(
            RoundedRectangle(cornerRadius: 34)
                .stroke(ESColor.blue.opacity(0.28), lineWidth: 1)
        )
        .shadow(color: ESColor.blue.opacity(0.3), radius: 30, y: -10)
        .padding(.horizontal, 0)
        .offset(y: appeared ? 0 : UIScreen.main.bounds.height)
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: appeared)
    }

    @ViewBuilder
    private func rewardBox<C: View>(@ViewBuilder content: () -> C) -> some View {
        content()
            .frame(maxWidth: .infinity).padding(14)
            .background(.white.opacity(0.7))
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))
    }
}
