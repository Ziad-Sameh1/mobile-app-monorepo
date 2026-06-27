import SwiftUI

struct PartyView: View {
    @EnvironmentObject var appState: AppState

    private var name: String { appState.onboarding.profile.name }

    var body: some View {
        VStack(spacing: 0) {
            // Pinned header — stays above scroll
            Text("Party")
                .font(ESFont.serif(30, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.6)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 62)
                .padding(.bottom, 14)
                .background(ESColor.background)

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    seasonBanner
                        .padding(.bottom, 22)

                    HStack(alignment: .lastTextBaseline) {
                        Text("Your party · weekly XP")
                            .font(ESFont.sans(12, weight: .bold)).foregroundColor(ESColor.muted)
                            .kerning(0.8).textCase(.uppercase)
                        Spacer()
                        Text("7 of 10 members").font(ESFont.sans(12)).foregroundColor(ESColor.mutedText)
                    }
                    .padding(.bottom, 12)

                    partyList
                        .padding(.bottom, 16)

                    // Invite CTA
                    Button { appState.toast("Invite link copied") } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "person.badge.plus").font(.system(size: 14, weight: .semibold))
                            Text("Invite a friend").font(ESFont.sans(14, weight: .semibold))
                        }
                        .foregroundColor(ESColor.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(ESColor.border, lineWidth: 1.5))
                    }
                    .buttonStyle(.plain)
                    .padding(.bottom, 22)

                    Text("Global leaderboard")
                        .font(ESFont.sans(12, weight: .bold)).foregroundColor(ESColor.muted)
                        .kerning(0.8).textCase(.uppercase)
                        .padding(.bottom, 12)

                    globalLeaderboard
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 120)
            }
        }
        .background(ESColor.background)
    }

    private var seasonBanner: some View {
        let s = Season.current
        return HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("SEASON \(s.number)")
                    .font(ESFont.mono(10.5, weight: .semibold)).foregroundColor(ESColor.accentDeep).tracking(1.2)
                Text(s.name)
                    .font(ESFont.serif(20, weight: .bold)).foregroundColor(ESColor.ink)
                Text(s.subtitle)
                    .font(ESFont.sans(12.5)).foregroundColor(ESColor.mutedText)
            }
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(hex: "E3B341"))
                    .frame(width: 52, height: 52)
                    .shadow(color: Color(hex: "E3B341").opacity(0.3), radius: 8, y: 4)
                Image(systemName: "star.fill").font(.system(size: 22)).foregroundColor(.white)
            }
        }
        .padding(18)
        .background(
            LinearGradient(colors: [Color(hex: "F4EFE7"), Color(hex: "EDE8DD")], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
    }

    private var partyList: some View {
        let members = PartyMember.samples(userName: name)
        return VStack(spacing: 0) {
            ForEach(Array(members.enumerated()), id: \.element.id) { idx, m in
                HStack(spacing: 13) {
                    Text("\(idx + 1)")
                        .font(ESFont.mono(13, weight: .semibold)).foregroundColor(ESColor.muted)
                        .frame(width: 18, alignment: .leading)

                    ZStack {
                        RoundedRectangle(cornerRadius: 11)
                            .fill(m.isCurrentUser ? Color(hex: "FBF1E8") : ESColor.surfaceMuted)
                            .frame(width: 38, height: 38)
                        ESFigureView(pose: m.pose, color: m.isCurrentUser ? ESColor.accent : Color(hex: "8A8578"), size: 26)
                    }

                    VStack(alignment: .leading, spacing: 1) {
                        Text(m.isCurrentUser ? "\(m.name) · you" : m.name)
                            .font(ESFont.sans(14.5, weight: .semibold)).foregroundColor(ESColor.ink)
                        Text(m.rank).font(ESFont.sans(11.5)).foregroundColor(ESColor.muted)
                    }
                    Spacer()
                    Text(m.weeklyXPFormatted)
                        .font(ESFont.mono(13.5, weight: .semibold)).foregroundColor(ESColor.ink)
                }
                .padding(.horizontal, 16).padding(.vertical, 13)
                .background(m.isCurrentUser ? Color(hex: "FBF6EC") : Color.white)

                if idx < members.count - 1 {
                    Divider().padding(.leading, 67)
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(ESColor.border, lineWidth: 1))
    }

    private var globalLeaderboard: some View {
        let entries = LeaderboardEntry.samples(userName: name)
        return VStack(spacing: 0) {
            ForEach(Array(entries.enumerated()), id: \.element.id) { idx, e in
                // Gap indicator between rank 3 and user's distant rank
                if idx == 3 {
                    HStack(spacing: 8) {
                        Rectangle().fill(ESColor.inputBg).frame(height: 1)
                        Text("· · ·").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                        Rectangle().fill(ESColor.inputBg).frame(height: 1)
                    }
                    .padding(.vertical, 8).padding(.horizontal, 16)
                    .background(Color.white)
                }

                HStack(spacing: 13) {
                    Text(e.position)
                        .font(ESFont.mono(13, weight: .bold))
                        .foregroundColor(idx < 3 ? ESColor.accentDeep : ESColor.muted)
                        .frame(width: 52, alignment: .leading)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    Text(e.name).font(ESFont.sans(14.5, weight: .semibold)).foregroundColor(ESColor.ink)
                    Spacer()

                    Text(e.rank.rawValue)
                        .font(ESFont.sans(10, weight: .bold)).foregroundColor(.white)
                        .kerning(0.5)
                        .padding(.horizontal, 7).padding(.vertical, 2)
                        .background(Color(hex: e.rank.color))
                        .clipShape(RoundedRectangle(cornerRadius: 6))

                    Text(e.xpFormatted)
                        .font(ESFont.mono(13, weight: .semibold)).foregroundColor(ESColor.mutedText)
                        .frame(minWidth: 54, alignment: .trailing)
                }
                .padding(.horizontal, 16).padding(.vertical, 13)
                .background(e.isCurrentUser ? Color(hex: "FBF6EC") : Color.white)

                if idx < entries.count - 1 && idx != 2 {
                    Divider().padding(.leading, 60)
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(ESColor.border, lineWidth: 1))
    }
}
