import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var appState: AppState

    private var p: UserProgress { appState.userProgress }
    private var name: String { appState.onboarding.profile.name }

    var body: some View {
        VStack(spacing: 0) {
            // Pinned header
            Text("Status")
                .font(ESFont.serif(30, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.6)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 62)
                .padding(.bottom, 14)
                .background(ESColor.background)

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    profileCard
                    attributesCard
                    rankCard

                    if p.streakDays > 0 {
                        streakCard
                    }

                    Text("Personal records")
                        .font(ESFont.sans(12, weight: .bold))
                        .foregroundColor(ESColor.muted)
                        .kerning(0.8)
                        .textCase(.uppercase)
                        .padding(.bottom, -4)

                    VStack(spacing: 11) {
                        ForEach(PersonalRecord.samples) { record in
                            recordRow(record)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
        }
        .background(ESColor.background)
    }

    private var profileCard: some View {
        HStack(spacing: 14) {
            ZStack(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(ESColor.surfaceMuted)
                    .frame(width: 58, height: 58)
                ESFigureView(pose: avatarPoses[appState.onboarding.profile.avatarPoseIndex], color: ESColor.accent, size: 42)
                    .frame(width: 58, height: 58)
                Text(p.rank.rawValue)
                    .font(ESFont.serif(11, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 22, height: 22)
                    .background(Color(hex: p.rank.color))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .offset(x: 2, y: 2)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text(name).font(ESFont.serif(21, weight: .semibold)).foregroundColor(ESColor.ink)
                Text("Level \(p.level) · Rank \(p.rank.rawValue)").font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
            }
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
    }

    private var attributesCard: some View {
        VStack(spacing: 12) {
            Text("Attributes")
                .font(ESFont.sans(12, weight: .bold))
                .foregroundColor(ESColor.muted)
                .kerning(0.8)
                .textCase(.uppercase)
            RadarChartView(stats: p.attributes).frame(maxWidth: .infinity)

            VStack(spacing: 6) {
                ForEach(p.attributes.asNamedPairs, id: \.name) { pair in
                    HStack {
                        Text(pair.name).font(ESFont.sans(13)).foregroundColor(ESColor.mutedText)
                        Spacer()
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 3).fill(ESColor.inputBg).frame(height: 4)
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(ESColor.accentLight)
                                    .frame(width: geo.size.width * CGFloat(pair.value) / 100.0, height: 4)
                            }
                        }
                        .frame(width: 60, height: 4)
                        Text("\(pair.value)")
                            .font(ESFont.mono(13, weight: .semibold))
                            .foregroundColor(ESColor.ink)
                            .frame(width: 28, alignment: .trailing)
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 18)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
    }

    private var rankCard: some View {
        let nextRank = p.rank.next
        let nextLabel = nextRank.map { "Rank \(p.rank.rawValue) → \($0.rawValue)" } ?? "Max rank reached"
        let xpProgress = Double(p.xp) / Double(p.xpMax)
        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .lastTextBaseline) {
                Text(nextLabel).font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                Spacer()
                Text("\(Int(xpProgress * 100))%").font(ESFont.mono(13, weight: .semibold)).foregroundColor(ESColor.accentDeep)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 5).fill(ESColor.inputBg).frame(height: 9)
                    RoundedRectangle(cornerRadius: 5)
                        .fill(LinearGradient(colors: [ESColor.gold, Color(hex: "9AA0A6")], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * xpProgress, height: 9)
                }
            }
            .frame(height: 9)
            Text(nextRank != nil ? "Keep training to level up and reach the next rank." : "You've reached the highest rank!")
                .font(ESFont.sans(12)).foregroundColor(ESColor.muted)
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
    }

    private var streakCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack(alignment: .lastTextBaseline) {
                Text("Streak").font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                Spacer()
                Text("\(p.streakDays) day\(p.streakDays == 1 ? "" : "s") · \(p.graceDaysLeft) grace left")
                    .font(ESFont.sans(12.5, weight: .semibold)).foregroundColor(ESColor.green)
            }
            HStack(spacing: 6) {
                ForEach(Array(streakPattern.enumerated()), id: \.offset) { _, active in
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(active ? ESColor.green : ESColor.inputBg)
                            .aspectRatio(1, contentMode: .fit)
                        if active {
                            Image(systemName: "checkmark")
                                .font(.system(size: 8, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: 20)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ESColor.border, lineWidth: 1))
    }

    private func recordRow(_ record: PersonalRecord) -> some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 1) {
                Text(record.label).font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                Text(record.subtitle).font(ESFont.sans(11.5)).foregroundColor(ESColor.muted)
            }
            Spacer()
            SparkLineView(values: record.history, color: ESColor.accent)
            Text(record.value)
                .font(ESFont.mono(17, weight: .semibold))
                .foregroundColor(ESColor.ink)
                .frame(minWidth: 48, alignment: .trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(ESColor.border, lineWidth: 1))
    }
}
