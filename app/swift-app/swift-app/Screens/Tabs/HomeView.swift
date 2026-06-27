import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState

    private var progress: UserProgress { appState.userProgress }
    private var ob: OnboardingState { appState.onboarding }
    private var name: String { ob.profile.name }
    private var hsProgress: SkillProgress { appState.skillProgress(for: "handstand") }
    private var hsCleared: Int { hsProgress.clearedCount }
    private var mastered: Bool { appState.handstandMastered }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                // Header
                headerRow
                    .padding(.bottom, 22)

                // Daily quest card
                dailyQuestCard
                    .padding(.bottom, 26)

                // Continue — Handstand path
                Text("Continue").font(ESFont.serif(15, weight: .semibold)).foregroundColor(ESColor.ink).padding(.bottom, 12)
                handstandProgressCard
                    .padding(.bottom, 26)

                // Foundations
                Text("Foundations").font(ESFont.serif(15, weight: .semibold)).foregroundColor(ESColor.ink).padding(.bottom, 4)
                Text("Mastered — but still log them anytime for XP.")
                    .font(ESFont.sans(12)).foregroundColor(ESColor.muted).padding(.bottom, 12)
                foundationsGrid
                    .padding(.bottom, 26)

                // Unlock next
                Text("Unlock next").font(ESFont.serif(15, weight: .semibold)).foregroundColor(ESColor.ink).padding(.bottom, 4)
                Text(mastered ? "Unlocked — your tree just grew" : "Master Handstand to reveal these paths")
                    .font(ESFont.sans(12)).foregroundColor(ESColor.muted).padding(.bottom, 12)
                unlockNextGrid
                    .padding(.bottom, 26)

                // Advanced
                Text("Advanced").font(ESFont.serif(15, weight: .semibold)).foregroundColor(ESColor.ink).padding(.bottom, 12)
                advancedGrid
            }
            .padding(.horizontal, 20)
            .padding(.top, 28)
            .padding(.bottom, 120)
        }
        .background(ESColor.background)
    }

    // MARK: - Header

    private var headerRow: some View {
        HStack(spacing: 13) {
            ZStack(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(ESColor.surfaceMuted)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(ESColor.border, lineWidth: 1))
                    .frame(width: 54, height: 54)
                ESFigureView(pose: avatarPoses[ob.profile.avatarPoseIndex], color: ESColor.accent, size: 40)
                    .frame(width: 54, height: 54)
                Text(progress.rank.rawValue)
                    .font(ESFont.serif(10, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 20, height: 20)
                    .background(Color(hex: progress.rank.color))
                    .clipShape(RoundedRectangle(cornerRadius: 7))
            }

            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .lastTextBaseline, spacing: 8) {
                    Text(name).font(ESFont.serif(19, weight: .semibold)).foregroundColor(ESColor.ink)
                    Text("Rank \(progress.rank.rawValue)").font(ESFont.sans(11, weight: .medium)).foregroundColor(ESColor.mutedText)
                }
                HStack(spacing: 8) {
                    Text("LV \(progress.level)").font(ESFont.mono(11, weight: .medium)).foregroundColor(ESColor.mutedText)
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4).fill(ESColor.inputBg).frame(height: 7)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(LinearGradient(colors: [Color(hex: "D4A27F"), ESColor.accent], startPoint: .leading, endPoint: .trailing))
                                .frame(width: geo.size.width * progress.xpPercent, height: 7)
                                .animation(.spring(response: 0.6), value: progress.xpPercent)
                        }
                    }
                    .frame(height: 7)
                    Text("\(progress.xp) / \(progress.xpMax)").font(ESFont.mono(10)).foregroundColor(ESColor.muted)
                }
            }
            Spacer()
            Button { appState.navigate(to: .profile) } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 16))
                    .foregroundColor(ESColor.mutedText)
                    .frame(width: 38, height: 38)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 11))
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(ESColor.border, lineWidth: 1))
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Daily quest

    private var dailyQuestCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16).fill(ESColor.surfaceMuted).frame(width: 72, height: 72)
                    FloatingFigureView(pose: avatarPoses[ob.profile.avatarPoseIndex], size: 54)
                }

                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 7) {
                        Circle().fill(ESColor.accent).frame(width: 6, height: 6)
                        Text("Daily Quest").font(ESFont.sans(10.5, weight: .bold)).foregroundColor(ESColor.accentDeep).kerning(1).textCase(.uppercase)
                    }
                    .padding(.bottom, 5)
                    Text("Freestanding handstand · 3 holds")
                        .font(ESFont.serif(17, weight: .semibold)).foregroundColor(ESColor.ink).lineSpacing(2).padding(.bottom, 8)
                    HStack(spacing: 6) {
                        Image(systemName: "clock").font(.system(size: 11)).foregroundColor(ESColor.mutedText)
                        Text(appState.formattedCountdown).font(ESFont.mono(12, weight: .medium)).foregroundColor(ESColor.mutedText)
                        Text("left today").font(ESFont.sans(11)).foregroundColor(ESColor.mutedText)
                    }
                }
                Spacer(minLength: 0)
            }

            Button { appState.startSession(for: "handstand") } label: {
                HStack(spacing: 7) {
                    Text("Start session").font(ESFont.sans(15, weight: .semibold)).foregroundColor(.white)
                    Image(systemName: "arrow.right").font(.system(size: 14, weight: .semibold)).foregroundColor(.white)
                }
                .frame(maxWidth: .infinity).frame(height: 46)
                .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
            .padding(.top, 14)
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }

    // MARK: - Handstand progress card

    private var handstandProgressCard: some View {
        Button { appState.openSkillDetail("handstand") } label: {
            HStack(spacing: 15) {
                ProgressRingView(
                    fraction: Double(hsCleared) / 5.0,
                    ringSize: 82,
                    content: AnyView(
                        ZStack {
                            Circle().fill(ESColor.surfaceMuted)
                            ESFigureView(pose: .handstand, color: ESColor.accent, size: 46)
                        }
                    )
                )

                VStack(alignment: .leading, spacing: 3) {
                    HStack(alignment: .center, spacing: 8) {
                        Text("Handstand").font(ESFont.serif(20, weight: .semibold)).foregroundColor(ESColor.ink)
                        Text("CONTROL")
                            .font(ESFont.sans(9.5, weight: .bold)).foregroundColor(ESColor.gold)
                            .kerning(0.6).padding(.horizontal, 6).padding(.vertical, 2)
                            .background(Color(hex: "FBF6EC"))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(hex: "E5D9C2"), lineWidth: 1))
                    }
                    Text("\(hsCleared) of 5 cleared · \(hsCleared >= 5 ? "Mastered" : "Freestanding next")")
                        .font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
                    HStack(spacing: 6) {
                        Text(hsCleared >= 5 ? "Review" : "Resume")
                            .font(ESFont.sans(13, weight: .semibold)).foregroundColor(ESColor.accentDeep)
                        Image(systemName: "arrow.right").font(.system(size: 12, weight: .bold)).foregroundColor(ESColor.accentDeep)
                    }
                    .padding(.top, 10)
                }
                Spacer(minLength: 0)
            }
        }
        .buttonStyle(.plain)
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }

    // MARK: - Foundations grid

    private let foundations: [(id: String, pose: PoseID)] = [
        ("pushup", .pushup), ("pullup", .pullup), ("dip", .dip), ("squat", .squat)
    ]

    private var foundationsGrid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)
        return LazyVGrid(columns: columns, spacing: 12) {
            ForEach(foundations, id: \.id) { item in
                let skill = Skill.find(item.id)!
                Button { appState.openSkillDetail(item.id) } label: {
                    VStack(alignment: .leading, spacing: 0) {
                        HStack {
                            ZStack {
                                RoundedRectangle(cornerRadius: 14).fill(ESColor.surfaceMuted).frame(width: 50, height: 50)
                                ESFigureView(pose: item.pose, color: Color(hex: "8A8578"), size: 38)
                            }
                            Spacer()
                            Image(systemName: "checkmark.circle.fill").font(.system(size: 20)).foregroundColor(ESColor.green)
                        }
                        Text(skill.name).font(ESFont.serif(16, weight: .semibold)).foregroundColor(ESColor.ink).padding(.top, 10)
                        Text("Mastered · log set").font(ESFont.sans(11.5, weight: .semibold)).foregroundColor(ESColor.green).padding(.top, 2)
                    }
                    .padding(14)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(ESColor.border, lineWidth: 1))
                    .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - Unlock next grid

    private var unlockNextGrid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)
        return LazyVGrid(columns: columns, spacing: 12) {
            unlockCard(skillId: "muscleup", pose: .muscleup)
            unlockCard(skillId: "frontlever", pose: .frontlever)
        }
    }

    @ViewBuilder
    private func unlockCard(skillId: String, pose: PoseID) -> some View {
        let skill = Skill.find(skillId)!
        Button {
            if mastered { appState.openSkillDetail(skillId) }
            else { appState.toast("🔒 Master Handstand first") }
        } label: {
            ZStack(alignment: .topTrailing) {
                VStack(alignment: .leading, spacing: 0) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(mastered ? ESColor.surfaceMuted : Color(hex: "EEEBE2"))
                            .frame(width: 50, height: 50)
                        if mastered {
                            ESFigureView(pose: pose, color: ESColor.accent, size: 38)
                        } else {
                            Image(systemName: "lock.fill")
                                .font(.system(size: 18))
                                .foregroundColor(Color(hex: "C9C3B6"))
                        }
                    }
                    Text(mastered ? skill.name : "???")
                        .font(ESFont.serif(16, weight: .semibold))
                        .foregroundColor(mastered ? ESColor.ink : ESColor.muted)
                        .padding(.top, 10)
                    Text(mastered ? "Unlocked" : "Locked")
                        .font(ESFont.sans(11.5, weight: .semibold))
                        .foregroundColor(mastered ? ESColor.blue : ESColor.muted)
                        .padding(.top, 2)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)

                if mastered {
                    Image(systemName: "sparkles")
                        .font(.system(size: 14))
                        .foregroundColor(ESColor.blue)
                        .padding(12)
                }
            }
            .background(mastered ? Color(hex: "3D7DFF").opacity(0.05) : Color(hex: "F6F4EE"))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(mastered ? Color(hex: "3D7DFF").opacity(0.3) : ESColor.border, lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.5), value: mastered)
    }

    // MARK: - Advanced grid

    private let advanced: [(id: String, name: String, pose: PoseID)] = [
        ("planche", "Planche", .hollow),
        ("pistolsquat", "Pistol squat", .squat),
    ]

    private var advancedGrid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)
        return LazyVGrid(columns: columns, spacing: 12) {
            ForEach(advanced, id: \.id) { item in
                Button { appState.toast("🔒 Advanced — unlocks deeper in the tree") } label: {
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 14).fill(Color(hex: "EEEBE2")).frame(width: 50, height: 50)
                            ESFigureView(pose: item.pose, color: ESColor.muted, size: 38).opacity(0.5)
                        }
                        Text(item.name).font(ESFont.serif(16, weight: .semibold)).foregroundColor(ESColor.mutedText).padding(.top, 10)
                        Text("Locked").font(ESFont.sans(11.5, weight: .medium)).foregroundColor(ESColor.muted).padding(.top, 2)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(hex: "F6F4EE"))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color(hex: "DAD6CB"), style: StrokeStyle(lineWidth: 1, dash: [5])))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

// Floating animation wrapper — used across session, detail, and home screens
struct FloatingFigureView: View {
    let pose: PoseID
    let size: CGFloat
    var color: Color = ESColor.accent
    @State private var up = false

    var body: some View {
        ESFigureView(pose: pose, color: color, size: size)
            .offset(y: up ? -5 : 0)
            .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: up)
            .onAppear { up = true }
    }
}
