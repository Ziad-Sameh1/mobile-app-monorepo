import SwiftUI

struct SkillDetailView: View {
    @EnvironmentObject var appState: AppState
    let skillId: String

    private var skill: Skill { Skill.find(skillId) ?? Skill.all[0] }
    private var sp: SkillProgress { appState.skillProgress(for: skillId) }
    private var isHandstand: Bool { skillId == "handstand" }
    private var cleared: Int { isHandstand ? sp.clearedCount : 0 }
    private var showSkillTest: Bool { isHandstand && sp.skillTestReady }

    var body: some View {
        ZStack(alignment: .bottom) {
            ESColor.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    heroSection
                    VStack(alignment: .leading, spacing: 0) {
                        detailContent
                    }
                    .padding(20)
                    Spacer(minLength: 170)
                }
            }

            // Bottom CTA
            VStack(spacing: 0) {
                LinearGradient(colors: [ESColor.background.opacity(0), ESColor.background],
                               startPoint: .top, endPoint: .bottom).frame(height: 32)
                ctaButton.padding(.horizontal, 20).padding(.bottom, 26)
                    .background(ESColor.background)
            }
        }
        .ignoresSafeArea(edges: .bottom)
        // Dismiss button pinned above hero, never obscured
        .overlay(alignment: .topLeading) {
            Button { appState.closeDetail() } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(ESColor.ink)
                    .frame(width: 40, height: 40)
                    .background(Color.white)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.12), radius: 6, y: 2)
            }
            .buttonStyle(.plain)
            .padding(.leading, 16)
            .padding(.top, 62)
        }
    }

    // MARK: - Hero

    private var heroSection: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(colors: [Color(hex: "F4F1E9"), Color(hex: "EAE6DB")],
                           startPoint: .topLeading, endPoint: .bottomTrailing)

            Canvas { ctx, size in
                let spacing: CGFloat = 11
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

            FloatingFigureView(pose: skill.pose, size: 160)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 20)
        }
        .frame(height: 300)
    }

    // MARK: - Content

    @ViewBuilder
    private var detailContent: some View {
        // Title + stat badge
        HStack(alignment: .center, spacing: 9) {
            Text(skill.name).font(ESFont.serif(30, weight: .bold)).foregroundColor(ESColor.ink).tracking(-0.6)
            Text(skill.stat.rawValue)
                .font(ESFont.sans(9.5, weight: .bold)).foregroundColor(ESColor.gold)
                .kerning(0.6).padding(.horizontal, 7).padding(.vertical, 3)
                .background(Color(hex: "FBF6EC"))
                .clipShape(RoundedRectangle(cornerRadius: 7))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color(hex: "E5D9C2"), lineWidth: 1))
        }
        .padding(.bottom, 4)

        Text(skill.description)
            .font(ESFont.sans(14.5)).foregroundColor(ESColor.mutedText).lineSpacing(4)
            .padding(.bottom, 16)

        if skill.mode == .path {
            pathDetail
        } else {
            repsDetail
        }
    }

    // MARK: - Path mode

    @ViewBuilder
    private var pathDetail: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Progress bar
            VStack(alignment: .leading, spacing: 9) {
                HStack(alignment: .lastTextBaseline) {
                    Text("Skill progress").font(ESFont.sans(13, weight: .semibold)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text("\(cleared)/\(skill.totalSubExercises)")
                        .font(ESFont.mono(13, weight: .semibold)).foregroundColor(ESColor.ink)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 5).fill(ESColor.inputBg).frame(height: 9)
                        RoundedRectangle(cornerRadius: 5)
                            .fill(LinearGradient(colors: [ESColor.accentLight, ESColor.accent], startPoint: .leading, endPoint: .trailing))
                            .frame(width: geo.size.width * Double(cleared) / Double(max(skill.totalSubExercises, 1)), height: 9)
                            .animation(.spring(response: 0.8), value: cleared)
                    }
                }
                .frame(height: 9)
            }
            .padding(16)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))

            Text("Sub-exercises")
                .font(ESFont.sans(12, weight: .bold)).foregroundColor(ESColor.muted)
                .kerning(0.8).textCase(.uppercase)

            VStack(spacing: 10) {
                ForEach(Array(skill.subExercises.enumerated()), id: \.element.id) { i, sub in
                    let done = isHandstand && i < cleared
                    HStack(spacing: 13) {
                        // Badge
                        ZStack {
                            Circle()
                                .fill(done ? ESColor.greenLight : ESColor.surfaceMuted)
                                .frame(width: 28, height: 28)
                            Text(done ? "✓" : "\(i + 1)")
                                .font(ESFont.mono(12, weight: .bold))
                                .foregroundColor(done ? ESColor.green : ESColor.muted)
                        }
                        VStack(alignment: .leading, spacing: 1) {
                            Text(sub.name).font(ESFont.sans(14.5, weight: .semibold)).foregroundColor(ESColor.ink)
                            Text("Target \(sub.target)").font(ESFont.sans(12)).foregroundColor(ESColor.mutedText)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 1) {
                            Text(sub.best)
                                .font(ESFont.mono(13, weight: .semibold))
                                .foregroundColor(done ? ESColor.green : ESColor.ink)
                            Text("best").font(ESFont.sans(10)).foregroundColor(ESColor.muted)
                        }
                    }
                    .padding(.horizontal, 15).padding(.vertical, 13)
                    .background(done ? Color.white : ESColor.surfaceTinted)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(done ? ESColor.border : Color(hex: "EADFC8"), lineWidth: 1))
                }
            }

            if let prereq = skill.prerequisiteNote {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark").font(.system(size: 12, weight: .bold)).foregroundColor(ESColor.green)
                    Text(prereq).font(ESFont.sans(12.5)).foregroundColor(ESColor.mutedText)
                }
            }
        }
    }

    // MARK: - Reps mode

    @ViewBuilder
    private var repsDetail: some View {
        HStack(spacing: 12) {
            statBox(label: "Your best", value: skill.personalBest ?? "—", valueColor: ESColor.ink)
            statBox(label: "Mastery target", value: skill.masteryTarget ?? "—", valueColor: ESColor.green)
        }
        .padding(.bottom, 18)

        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "checkmark.circle.fill").font(.system(size: 18)).foregroundColor(ESColor.green)
            Text("Mastered. Still part of your training — log a set anytime to bank XP and keep your rank.")
                .font(ESFont.sans(13)).foregroundColor(Color(hex: "2F6B45")).lineSpacing(3)
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
        .background(ESColor.greenLight)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(hex: "CDE6D6"), lineWidth: 1))
    }

    private func statBox(label: String, value: String, valueColor: Color) -> some View {
        VStack(spacing: 3) {
            Text(label).font(ESFont.sans(10, weight: .regular)).foregroundColor(ESColor.muted).kerning(0.8).textCase(.uppercase)
            Text(value).font(ESFont.mono(28, weight: .semibold)).foregroundColor(valueColor)
        }
        .frame(maxWidth: .infinity).padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))
    }

    // MARK: - CTA

    @ViewBuilder
    private var ctaButton: some View {
        if showSkillTest {
            Button { appState.takeSkillTest(for: skillId) } label: {
                HStack(spacing: 9) {
                    Image(systemName: "bolt.fill").font(.system(size: 16)).foregroundColor(ESColor.blue)
                    Text("Take Skill Test").font(ESFont.sans(16, weight: .bold)).foregroundColor(ESColor.blue)
                }
                .frame(maxWidth: .infinity).frame(height: 54)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(ESColor.blue.opacity(0.3), lineWidth: 1.5))
            }
            .buttonStyle(.plain)
        } else {
            Button { appState.startSession(for: skillId) } label: {
                HStack(spacing: 8) {
                    Text(skill.mode == .reps ? "Train it — log a set" : "Start session")
                        .font(ESFont.sans(16, weight: .semibold)).foregroundColor(.white)
                    Image(systemName: "arrow.right").font(.system(size: 14, weight: .semibold)).foregroundColor(.white)
                }
                .frame(maxWidth: .infinity).frame(height: 54)
                .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .buttonStyle(.plain)

            if isHandstand && !sp.skillTestReady && cleared < skill.totalSubExercises {
                Text("Skill Test unlocks at \(skill.totalSubExercises)/\(skill.totalSubExercises)")
                    .font(ESFont.sans(11.5)).foregroundColor(ESColor.muted)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 10)
            }
        }
    }
}
