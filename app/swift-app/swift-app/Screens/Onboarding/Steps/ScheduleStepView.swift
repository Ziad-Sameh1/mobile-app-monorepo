import SwiftUI

struct ScheduleStepView: View {
    @Binding var profile: UserProfile

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Your rhythm")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .padding(.bottom, 6)

            Text("We'll keep daily quests realistic — never punishing.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 26)

            VStack(spacing: 14) {
                HStack(alignment: .lastTextBaseline) {
                    Text("Days per week").font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text("\(profile.daysPerWeek)")
                        .font(ESFont.serif(24, weight: .bold))
                        .foregroundColor(ESColor.ink)
                }
                Slider(value: Binding(
                    get: { Double(profile.daysPerWeek) },
                    set: { profile.daysPerWeek = Int($0) }
                ), in: 2...6, step: 1)
                .tint(ESColor.accent)
                HStack {
                    Text("2 days").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                    Spacer()
                    Text("6 days").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                }
            }
            .padding(.bottom, 30)

            Text("Reminder time")
                .font(ESFont.sans(14, weight: .semibold))
                .foregroundColor(ESColor.ink)
                .padding(.bottom, 12)

            FlowLayout(spacing: 9) {
                ForEach(reminderTimes + ["No reminder"], id: \.self) { time in
                    let isNone = time == "No reminder"
                    let selected = isNone ? profile.reminderTime.isEmpty : profile.reminderTime == time
                    Button {
                        profile.reminderTime = isNone ? "" : time
                    } label: {
                        Text(time)
                            .font(ESFont.mono(13, weight: .medium))
                            .foregroundColor(selected ? Color.white : ESColor.mutedText)
                            .padding(.vertical, 10)
                            .padding(.horizontal, 15)
                            .background(selected ? ESColor.ink : Color.white)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(selected ? ESColor.ink : ESColor.border, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
