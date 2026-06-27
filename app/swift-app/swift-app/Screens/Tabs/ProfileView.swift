import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState

    private var ob: OnboardingState { appState.onboarding }
    private var p: UserProgress { appState.userProgress }

    var body: some View {
        VStack(spacing: 0) {
            // Pinned header
            Text("Profile")
                .font(ESFont.serif(30, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.6)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 28)
                .padding(.bottom, 14)
                .background(ESColor.background)

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Profile card with edit hint
                    HStack(spacing: 14) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16).fill(ESColor.surfaceMuted).frame(width: 58, height: 58)
                            ESFigureView(pose: avatarPoses[ob.profile.avatarPoseIndex], color: ESColor.accent, size: 42)
                                .frame(width: 58, height: 58)
                        }
                        VStack(alignment: .leading, spacing: 1) {
                            Text(ob.profile.name).font(ESFont.serif(21, weight: .semibold)).foregroundColor(ESColor.ink)
                            Text("Rank \(p.rank.rawValue) · Level \(p.level)").font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
                        }
                        Spacer()
                        Button { appState.toast("Profile editing coming soon") } label: {
                            Text("Edit")
                                .font(ESFont.sans(13, weight: .semibold)).foregroundColor(ESColor.accentDeep)
                                .padding(.horizontal, 14).padding(.vertical, 7)
                                .background(ESColor.surfaceTinted)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
                    .padding(.bottom, 18)

                    accountCard
                        .padding(.bottom, 22)

                    Text("Settings")
                        .font(ESFont.sans(12, weight: .bold)).foregroundColor(ESColor.muted)
                        .kerning(0.8).textCase(.uppercase)
                        .padding(.bottom, 12)

                    settingsCard
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 120)
            }
        }
        .background(ESColor.background)
    }

    private var accountCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: "person.crop.circle").font(.system(size: 15)).foregroundColor(ESColor.blueLight)
                Text("Account is optional").font(ESFont.sans(13, weight: .semibold)).foregroundColor(.white)
            }
            Text("You're training locally — everything's saved on this device. Create a free account to back up, sync across devices & join leaderboards.")
                .font(ESFont.sans(13)).foregroundColor(.white.opacity(0.65)).lineSpacing(3)

            Button { appState.toast("Optional — your local progress stays untouched") } label: {
                Text("Create account").font(ESFont.sans(14.5, weight: .bold)).foregroundColor(ESColor.ink)
                    .frame(maxWidth: .infinity).frame(height: 46)
                    .background(ESColor.background).clipShape(RoundedRectangle(cornerRadius: 13))
            }
            .buttonStyle(.plain)
        }
        .padding(18)
        .background(ESColor.ink)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    private var settingsCard: some View {
        VStack(spacing: 0) {
            // Units
            Button { appState.toast("Coming soon") } label: {
                HStack {
                    Text("Units").font(ESFont.sans(14.5)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text(ob.profile.unitSystem == .metric ? "cm · kg" : "ft · lb")
                        .font(ESFont.sans(13)).foregroundColor(ESColor.muted)
                }
                .padding(.horizontal, 16).padding(.vertical, 15)
            }
            .buttonStyle(.plain)
            Divider().padding(.leading, 16)

            // Reminders toggle
            HStack {
                Text("Reminders").font(ESFont.sans(14.5)).foregroundColor(ESColor.ink)
                Spacer()
                Toggle("", isOn: Binding(
                    get: { appState.remindersOn },
                    set: { appState.remindersOn = $0 }
                ))
                .labelsHidden()
                .tint(ESColor.accent)
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
            Divider().padding(.leading, 16)

            // Theme
            Button { appState.toast("Dark mode coming soon") } label: {
                HStack {
                    Text("Theme").font(ESFont.sans(14.5)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text("Light").font(ESFont.sans(13)).foregroundColor(ESColor.muted)
                    Image(systemName: "chevron.right").font(.system(size: 13)).foregroundColor(ESColor.muted)
                }
                .padding(.horizontal, 16).padding(.vertical, 15)
            }
            .buttonStyle(.plain)
            Divider().padding(.leading, 16)

            // Export
            Button { appState.toast("Export coming soon") } label: {
                HStack {
                    Text("Export my data").font(ESFont.sans(14.5)).foregroundColor(ESColor.ink)
                    Spacer()
                    Image(systemName: "chevron.right").font(.system(size: 13)).foregroundColor(ESColor.muted)
                }
                .padding(.horizontal, 16).padding(.vertical, 15)
            }
            .buttonStyle(.plain)
            Divider().padding(.leading, 16)

            // Privacy
            Button { appState.toast("Privacy policy coming soon") } label: {
                HStack {
                    Text("Privacy").font(ESFont.sans(14.5)).foregroundColor(ESColor.ink)
                    Spacer()
                    Image(systemName: "chevron.right").font(.system(size: 13)).foregroundColor(ESColor.muted)
                }
                .padding(.horizontal, 16).padding(.vertical, 15)
            }
            .buttonStyle(.plain)
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(ESColor.border, lineWidth: 1))
    }
}
