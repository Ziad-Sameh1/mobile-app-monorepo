import SwiftUI

private let avatarBgs: [Color] = [
    Color(hex: "FBF1E8"), Color(hex: "EDF1F7"), Color(hex: "F0F4EC"),
    Color(hex: "F6EEF1"), Color(hex: "EEF2F2"), Color(hex: "F4F0E6"),
]

struct AvatarStepView: View {
    @Binding var profile: UserProfile

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Choose your Hunter")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .padding(.bottom, 6)

            Text("Your avatar leads every demo and unlock.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 22)

            // Avatar grid
            let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(Array(avatarPoses.enumerated()), id: \.offset) { i, pose in
                    let selected = profile.avatarPoseIndex == i
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            profile.avatarPoseIndex = i
                        }
                    } label: {
                        ZStack {
                            (selected ? ESColor.surfaceTinted : avatarBgs[i])
                            ESFigureView(
                                pose: pose,
                                color: selected ? ESColor.accent : Color(hex: "8A8578"),
                                size: 54
                            )
                        }
                        .aspectRatio(1, contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(selected ? ESColor.accent : ESColor.border, lineWidth: selected ? 2.5 : 1)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.bottom, 26)

            Text("Display name")
                .font(ESFont.sans(14, weight: .semibold))
                .foregroundColor(ESColor.ink)
                .padding(.bottom, 9)

            TextField("Your Hunter name", text: $profile.name)
                .font(ESFont.serif(18))
                .foregroundColor(ESColor.ink)
                .padding(.horizontal, 16)
                .frame(height: 52)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(ESColor.border, lineWidth: 1.5)
                )
        }
    }
}
