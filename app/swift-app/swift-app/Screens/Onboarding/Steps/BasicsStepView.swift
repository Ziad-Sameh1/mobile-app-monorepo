import SwiftUI

struct BasicsStepView: View {
    @Binding var profile: UserProfile

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("The basics")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .padding(.bottom, 6)

            Text("Used to scale your targets — never to judge you.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 26)

            // Unit toggle
            HStack(spacing: 4) {
                ForEach(UnitSystem.allCases, id: \.self) { unit in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            profile.unitSystem = unit
                        }
                    } label: {
                        Text(unit.heightLabel)
                            .font(ESFont.sans(14, weight: .semibold))
                            .foregroundColor(profile.unitSystem == unit ? ESColor.ink : ESColor.muted)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(profile.unitSystem == unit ? Color.white : Color.clear)
                                    .shadow(color: profile.unitSystem == unit ? .black.opacity(0.08) : .clear, radius: 2, y: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(4)
            .background(RoundedRectangle(cornerRadius: 13).fill(Color(hex: "F0EEE6")))
            .padding(.bottom, 26)

            // Height slider
            VStack(spacing: 12) {
                HStack {
                    Text("Height").font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text(profile.formattedHeight)
                        .font(ESFont.mono(15, weight: .semibold))
                        .foregroundColor(ESColor.accentDeep)
                }
                Slider(value: Binding(
                    get: { Double(profile.heightCm) },
                    set: { profile.heightCm = Int($0) }
                ), in: 140...210, step: 1)
                .tint(ESColor.accent)
                HStack {
                    Text("140 cm").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                    Spacer()
                    Text("210 cm").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                }
            }
            .padding(.bottom, 24)

            // Weight slider
            VStack(spacing: 12) {
                HStack {
                    Text("Weight").font(ESFont.sans(14, weight: .semibold)).foregroundColor(ESColor.ink)
                    Spacer()
                    Text(profile.formattedWeight)
                        .font(ESFont.mono(15, weight: .semibold))
                        .foregroundColor(ESColor.accentDeep)
                }
                Slider(value: Binding(
                    get: { Double(profile.weightKg) },
                    set: { profile.weightKg = Int($0) }
                ), in: 40...140, step: 1)
                .tint(ESColor.accent)
                HStack {
                    Text("40 kg").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                    Spacer()
                    Text("140 kg").font(ESFont.mono(11)).foregroundColor(ESColor.muted)
                }
            }
        }
    }
}
