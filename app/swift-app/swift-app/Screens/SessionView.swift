import SwiftUI

struct SessionView: View {
    @EnvironmentObject var appState: AppState

    private var s: SessionState { appState.session }
    private var skill: Skill { Skill.find(s.skillId) ?? Skill.all[0] }

    @State private var xpFlash: String = ""
    @State private var showXP: Bool = false

    var body: some View {
        ZStack {
            ESColor.background.ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                sessionHeader.padding(.top, 62).padding(.horizontal, 20).padding(.bottom, 18)

                // Set dots
                HStack(spacing: 10) {
                    ForEach(0..<3) { i in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(i < s.setIndex ? ESColor.green : ESColor.inputBg)
                            .frame(width: 44, height: 6)
                            .animation(.easeInOut(duration: 0.3), value: s.setIndex)
                    }
                }

                Spacer()

                // Figure box
                figureBox.padding(.horizontal, 24)

                // Timer / reps (hide after completion)
                if !s.isDone {
                    Spacer().frame(height: 28)
                    inputSection.padding(.horizontal, 24)
                }

                Spacer()

                // XP flash
                if showXP {
                    Text(xpFlash)
                        .font(ESFont.mono(23, weight: .bold))
                        .foregroundColor(ESColor.blue)
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .offset(y: 6)),
                            removal: .opacity.combined(with: .offset(y: -46))
                        ))
                }

                // Bottom controls
                bottomControls.padding(.horizontal, 24).padding(.bottom, 40)
            }
        }
        .transition(.move(edge: .bottom))
    }

    private var sessionHeader: some View {
        HStack {
            Button { appState.exitSession() } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 16, weight: .semibold)).foregroundColor(ESColor.ink)
                    .frame(width: 38, height: 38)
                    .background(ESColor.surfaceMuted)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(ESColor.border, lineWidth: 1))
            }
            .buttonStyle(.plain)

            Spacer()

            VStack(spacing: 2) {
                Text("Session · \(skill.name)")
                    .font(ESFont.sans(10, weight: .regular)).foregroundColor(ESColor.muted)
                    .kerning(1.4).textCase(.uppercase)
                Text(s.mode == .hold ? "Freestanding hold" : "\(skill.name) · sets")
                    .font(ESFont.serif(17, weight: .semibold)).foregroundColor(ESColor.ink)
            }

            Spacer()
            Color.clear.frame(width: 38, height: 38)
        }
    }

    private var figureBox: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 32)
                .fill(RadialGradient(
                    colors: [Color(hex: "F4EFE7"), Color(hex: "ECE8DE")],
                    center: .init(x: 0.5, y: 0.45),
                    startRadius: 0, endRadius: 120
                ))
                .overlay(RoundedRectangle(cornerRadius: 32).stroke(ESColor.border, lineWidth: 1))

            Canvas { ctx, size in
                let spacing: CGFloat = 12
                var path = Path()
                var x = spacing
                while x < size.width {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: size.height))
                    x += spacing
                }
                var y = spacing
                while y < size.height {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: size.width, y: y))
                    y += spacing
                }
                ctx.stroke(path, with: .color(Color(hex: "E5E0D4").opacity(0.5)), lineWidth: 1)
            }
            .clipShape(RoundedRectangle(cornerRadius: 32))

            FloatingFigureView(pose: skill.pose, size: 138)
        }
        .frame(width: 208, height: 208)
    }

    @ViewBuilder
    private var inputSection: some View {
        if s.mode == .hold {
            VStack(spacing: 8) {
                HStack(alignment: .lastTextBaseline, spacing: 2) {
                    Text(s.isDone ? "10.0" : String(format: "%.1f", s.elapsed))
                        .font(ESFont.mono(66, weight: .semibold))
                        .foregroundColor(s.holding ? ESColor.accent : ESColor.ink)
                        .animation(.easeInOut(duration: 0.3), value: s.holding)
                    Text("s").font(ESFont.mono(24, weight: .medium)).foregroundColor(ESColor.muted)
                }
                Text(s.sessionHint).font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
            }
        } else {
            VStack(spacing: 12) {
                HStack(spacing: 22) {
                    Button { s.decrementReps() } label: {
                        Text("−").font(ESFont.sans(26, weight: .semibold)).foregroundColor(ESColor.ink)
                            .frame(width: 50, height: 50)
                            .background(Color.white)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(ESColor.border, lineWidth: 1.5))
                    }
                    .buttonStyle(.plain)

                    Text("\(s.reps)")
                        .font(ESFont.mono(66, weight: .semibold))
                        .foregroundColor(ESColor.ink)
                        .frame(minWidth: 90, alignment: .center)

                    Button { s.incrementReps() } label: {
                        Text("+").font(ESFont.sans(26, weight: .semibold)).foregroundColor(.white)
                            .frame(width: 50, height: 50)
                            .background(ESColor.ink).clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }
                Text("reps this set").font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
            }
        }
    }

    @ViewBuilder
    private var bottomControls: some View {
        if s.isDone {
            VStack(spacing: 16) {
                VStack(spacing: 4) {
                    Text(s.skillId == "handstand" ? "All 3 holds logged" : "Session complete")
                        .font(ESFont.serif(21, weight: .semibold)).foregroundColor(ESColor.ink)
                    Text(s.skillId == "handstand"
                         ? "Freestanding handstand cleared · skill at 5/5"
                         : "\(skill.name) · 3 sets banked")
                        .font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
                }
                Button { appState.finishSession() } label: {
                    HStack(spacing: 8) {
                        Text(s.skillId == "handstand" ? "Finish · Skill Test ready" : "Finish session")
                            .font(ESFont.sans(16, weight: .bold)).foregroundColor(.white)
                        Image(systemName: "arrow.right").font(.system(size: 14, weight: .semibold)).foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity).frame(height: 56)
                    .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)
            }
        } else {
            VStack(spacing: 12) {
                Button {
                    let earned = s.primaryAction()
                    if earned > 0 {
                        appState.userProgress.addXP(earned)
                        withAnimation {
                            xpFlash = "+\(earned) XP"
                            showXP = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.3) {
                            withAnimation { showXP = false }
                        }
                    }
                } label: {
                    Text(s.actionLabel)
                        .font(ESFont.sans(17, weight: .bold)).foregroundColor(.white)
                        .frame(maxWidth: .infinity).frame(height: 64)
                        .background(s.holding ? ESColor.accent : ESColor.ink)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .shadow(color: ESColor.accent.opacity(0.18), radius: 8, y: 4)
                        .animation(.easeInOut(duration: 0.2), value: s.holding)
                }
                .buttonStyle(.plain)

                Text("Set \(s.setHuman) of 3 · \(s.targetLabel)")
                    .font(ESFont.sans(12)).foregroundColor(ESColor.muted)
            }
        }
    }
}
