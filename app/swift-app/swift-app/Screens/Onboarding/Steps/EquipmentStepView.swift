import SwiftUI

struct EquipmentStepView: View {
    @Binding var equipment: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("What do you have?")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .padding(.bottom, 6)

            Text("Unlocks the right skills first. No gear? Totally fine.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 22)

            VStack(spacing: 12) {
                ForEach(availableEquipment) { option in
                    let selected = equipment.contains(option.label)
                    Button {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            if selected { equipment.removeAll { $0 == option.label } }
                            else { equipment.append(option.label) }
                        }
                    } label: {
                        HStack(spacing: 14) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selected ? ESColor.surfaceTinted : ESColor.surfaceMuted)
                                    .frame(width: 44, height: 44)
                                ESFigureView(pose: option.pose, color: selected ? ESColor.accent : Color(hex: "8A8578"), size: 26)
                            }
                            VStack(alignment: .leading, spacing: 1) {
                                Text(option.label)
                                    .font(ESFont.sans(15.5, weight: .semibold))
                                    .foregroundColor(ESColor.ink)
                                Text(option.description)
                                    .font(ESFont.sans(12.5))
                                    .foregroundColor(ESColor.mutedText)
                            }
                            Spacer()
                            ZStack {
                                Circle()
                                    .stroke(selected ? ESColor.accent : Color(hex: "DAD6CB"), lineWidth: 2)
                                    .frame(width: 24, height: 24)
                                if selected {
                                    Circle().fill(ESColor.accent).frame(width: 24, height: 24)
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .padding(16)
                        .background(selected ? ESColor.surfaceTinted : Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(selected ? ESColor.accent : ESColor.border, lineWidth: 1.5)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }

        }
    }
}
