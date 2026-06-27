import SwiftUI

struct SplashView: View {
    @State private var appeared = false

    var body: some View {
        ZStack {
            ESColor.background.ignoresSafeArea()

            VStack(spacing: 26) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(ESColor.ink)
                        .frame(width: 84, height: 84)
                    ESFigureView(pose: .handstand, color: ESColor.accent, size: 50)
                }
                .scaleEffect(appeared ? 1 : 0.86)
                .opacity(appeared ? 1 : 0)
                .animation(.spring(response: 0.7, dampingFraction: 0.7).delay(0.1), value: appeared)

                VStack(spacing: 8) {
                    Text("Easysthenics")
                        .font(ESFont.serif(27, weight: .bold))
                        .foregroundColor(ESColor.ink)
                        .tracking(-0.27)

                    Text("▸ SYSTEM IS ONLINE")
                        .font(ESFont.mono(11, weight: .semibold))
                        .foregroundColor(ESColor.muted)
                        .tracking(1.76)
                }
                .offset(y: appeared ? 0 : 28)
                .opacity(appeared ? 1 : 0)
                .animation(.easeOut(duration: 0.6).delay(0.3), value: appeared)
            }
        }
        .onAppear { appeared = true }
    }
}

#Preview { SplashView() }
