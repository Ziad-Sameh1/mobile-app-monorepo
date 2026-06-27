import SwiftUI

struct LoadingStepView: View {
    @State private var barWidth: CGFloat = 0

    var body: some View {
        VStack(spacing: 0) {
            Text("▸ THE SYSTEM")
                .font(ESFont.mono(11, weight: .semibold))
                .foregroundColor(ESColor.blue)
                .tracking(1.8)
                .padding(.bottom, 18)

            Text("Calibrating your\nSystem…")
                .font(ESFont.serif(26, weight: .bold))
                .foregroundColor(ESColor.ink)
                .multilineTextAlignment(.center)
                .padding(.bottom, 30)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(ESColor.inputBg)
                        .frame(height: 6)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(colors: [ESColor.blue, Color(hex: "5B8DEF")],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(width: barWidth * geo.size.width, height: 6)
                        .animation(.easeOut(duration: 2.0), value: barWidth)
                }
            }
            .frame(width: 200, height: 6)
            .padding(.bottom, 16)

            Text("Mapping your stats & recommended paths")
                .font(ESFont.sans(12.5))
                .foregroundColor(ESColor.muted)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(.top, 84)
        .onAppear {
            barWidth = 0
            barWidth = 1.0
        }
    }
}
