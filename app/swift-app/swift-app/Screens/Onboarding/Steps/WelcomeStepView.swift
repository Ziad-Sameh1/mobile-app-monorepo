import SwiftUI
import Combine

struct WelcomeStepView: View {
    @State private var float = false
    @State private var dotCount = 0
    private let timer = Timer.publish(every: 0.5, on: .main, in: .common).autoconnect()

    private var statusText: String {
        let dots = String(repeating: ".", count: dotCount + 1)
        return "▸ INITIALIZING\(dots)"
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            ZStack {
                RoundedRectangle(cornerRadius: 22)
                    .fill(ESColor.ink)
                    .frame(width: 76, height: 76)
                ESFigureView(pose: .handstand, color: ESColor.accent, size: 46)
            }
            .offset(y: float ? -5 : 0)
            .animation(.easeInOut(duration: 2.5).repeatForever(autoreverses: true), value: float)
            .onAppear { float = true }
            .padding(.bottom, 30)

            Text("Your body is\nthe dungeon.")
                .font(ESFont.serif(34, weight: .bold))
                .foregroundColor(ESColor.ink)
                .multilineTextAlignment(.center)
                .tracking(-0.68)
                .lineSpacing(2)

            Text("Master real calisthenics skills — handstand, muscle-up, lever — and rank up as you go. The System tracks every gain.")
                .font(ESFont.sans(16))
                .foregroundColor(ESColor.mutedText)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.top, 16)
                .padding(.horizontal, 6)
                .frame(maxWidth: 300)

            Text(statusText)
                .font(ESFont.mono(11, weight: .medium))
                .foregroundColor(ESColor.blue)
                .tracking(1.4)
                .padding(.top, 26)
                .animation(.none, value: dotCount)
                .onReceive(timer) { _ in dotCount = (dotCount + 1) % 3 }

            Spacer()
        }
        .padding(.horizontal, 20)
    }
}
