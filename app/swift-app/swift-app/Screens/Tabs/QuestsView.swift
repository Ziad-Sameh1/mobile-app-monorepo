import SwiftUI

struct QuestsView: View {
    @EnvironmentObject var appState: AppState
    let daily = DailyQuest.sample
    let weeklies = WeeklyChallenge.samples
    let side = SideQuest.samples

    var body: some View {
        VStack(spacing: 0) {
            // Pinned header
            Text("Quests")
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
                    dailyCard
                        .padding(.bottom, 22)

                    sectionLabel("Weekly challenges")
                        .padding(.bottom, 12)
                    VStack(spacing: 12) {
                        ForEach(weeklies) { w in weeklyCard(w) }
                    }
                    .padding(.bottom, 22)

                    sectionLabel("More quests")
                        .padding(.bottom, 12)
                    VStack(spacing: 10) {
                        ForEach(side) { q in sideQuestRow(q) }
                    }
                    .padding(.bottom, 20)

                    HStack(alignment: .top, spacing: 9) {
                        Image(systemName: "info.circle").font(.system(size: 14)).foregroundColor(ESColor.mutedText).padding(.top, 1)
                        Text("Miss a day? Your streak just pauses — no lost progress. Grace days keep it gentle.")
                            .font(ESFont.sans(12.5)).foregroundColor(ESColor.mutedText).lineSpacing(3)
                    }
                    .padding(.horizontal, 15).padding(.vertical, 13)
                    .background(ESColor.surfaceMuted).clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 120)
            }
        }
        .background(ESColor.background)
    }

    private var dailyCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 7) {
                Circle().fill(ESColor.accentLight).frame(width: 6, height: 6)
                Text("Today's Daily Quest")
                    .font(ESFont.sans(10.5, weight: .bold)).foregroundColor(ESColor.accentLight)
                    .kerning(1).textCase(.uppercase)
            }
            .padding(.bottom, 9)

            Text(daily.title).font(ESFont.serif(21, weight: .semibold)).foregroundColor(.white).lineSpacing(2)
            Text(daily.subtitle).font(ESFont.sans(13.5)).foregroundColor(.white.opacity(0.65)).padding(.top, 3)

            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "clock").font(.system(size: 11)).foregroundColor(.white.opacity(0.6))
                    Text(appState.formattedCountdown).font(ESFont.mono(12)).foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                Text("+\(daily.xpReward) XP")
                    .font(ESFont.mono(13, weight: .semibold)).foregroundColor(.white.opacity(0.85))
            }
            .padding(.top, 16)

            Button { appState.startSession(for: daily.skillId) } label: {
                Text("Start session").font(ESFont.sans(15, weight: .bold)).foregroundColor(ESColor.ink)
                    .frame(maxWidth: .infinity).frame(height: 46)
                    .background(ESColor.background).clipShape(RoundedRectangle(cornerRadius: 13))
            }
            .buttonStyle(.plain)
            .padding(.top, 14)
        }
        .padding(18)
        .background(ESColor.ink)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    private func weeklyCard(_ w: WeeklyChallenge) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .lastTextBaseline) {
                Text(w.name).font(ESFont.serif(16, weight: .semibold)).foregroundColor(ESColor.ink)
                Spacer()
                Text(w.progressLabel).font(ESFont.mono(12, weight: .semibold)).foregroundColor(ESColor.accentDeep)
            }
            Text(w.subtitle).font(ESFont.sans(12.5)).foregroundColor(ESColor.mutedText).padding(.vertical, 3)
                .padding(.top, 0).padding(.bottom, 11)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4).fill(ESColor.inputBg).frame(height: 7)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(LinearGradient(colors: [ESColor.accentLight, ESColor.accent], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * w.progressFraction, height: 7)
                }
            }
            .frame(height: 7)
        }
        .padding(.horizontal, 16).padding(.vertical, 15)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(ESColor.border, lineWidth: 1))
    }

    private func sideQuestRow(_ q: SideQuest) -> some View {
        HStack(spacing: 13) {
            VStack(alignment: .leading, spacing: 1) {
                Text(q.name).font(ESFont.sans(14.5, weight: .semibold)).foregroundColor(ESColor.ink)
                Text(q.xpLabel).font(ESFont.sans(11.5)).foregroundColor(ESColor.muted)
            }
            Spacer()
            Button { appState.toast("Added · \(q.name)") } label: {
                Text("Track it").font(ESFont.sans(13, weight: .semibold)).foregroundColor(ESColor.accentDeep)
                    .padding(.horizontal, 16).padding(.vertical, 8)
                    .background(ESColor.surfaceMuted).clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 15).padding(.vertical, 13)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(ESColor.border, lineWidth: 1))
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text).font(ESFont.sans(12, weight: .bold)).foregroundColor(ESColor.muted).kerning(0.8).textCase(.uppercase)
    }
}
