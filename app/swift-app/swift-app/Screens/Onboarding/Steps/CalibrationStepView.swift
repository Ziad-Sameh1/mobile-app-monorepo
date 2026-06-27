import SwiftUI

private struct CalRow {
    let key: WritableKeyPath<CalibrationData, Int>
    let label: String
    let unit: String
    let step: Int
}

private let calRows: [CalRow] = [
    CalRow(key: \.pushups,  label: "Push-ups",          unit: "max reps",  step: 1),
    CalRow(key: \.pullups,  label: "Pull-ups",          unit: "max reps",  step: 1),
    CalRow(key: \.dips,     label: "Dips",              unit: "max reps",  step: 1),
    CalRow(key: \.squats,   label: "Bodyweight squats", unit: "max reps",  step: 1),
    CalRow(key: \.plankSec, label: "Plank hold",        unit: "seconds",   step: 5),
]

private let calMax: [PartialKeyPath<CalibrationData>: Int] = [
    \CalibrationData.pushups:  100,
    \CalibrationData.pullups:  50,
    \CalibrationData.dips:     80,
    \CalibrationData.squats:   200,
    \CalibrationData.plankSec: 600,
]

struct CalibrationStepView: View {
    @Binding var calibration: CalibrationData

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("What can you do now?")
                .font(ESFont.serif(28, weight: .bold))
                .foregroundColor(ESColor.ink)
                .tracking(-0.28)
                .padding(.bottom, 6)

            Text("Your honest max for each — sets your starting floor.")
                .font(ESFont.sans(14.5))
                .foregroundColor(ESColor.mutedText)
                .padding(.bottom, 18)

            // Beginner toggle
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    let next = !calibration.beginner
                    if next { calibration = CalibrationData.zero }
                    else { calibration = CalibrationData(pushups: 12, pullups: 5, dips: 8, squats: 25, plankSec: 30, beginner: false) }
                }
            } label: {
                HStack(spacing: 11) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 7)
                            .stroke(calibration.beginner ? ESColor.accent : Color(hex: "DAD6CB"), lineWidth: 2)
                            .frame(width: 22, height: 22)
                        if calibration.beginner {
                            RoundedRectangle(cornerRadius: 7).fill(ESColor.accent).frame(width: 22, height: 22)
                            Image(systemName: "checkmark").font(.system(size: 11, weight: .bold)).foregroundColor(.white)
                        }
                    }
                    Text("I'm a beginner — start me from zero")
                        .font(ESFont.sans(14, weight: .semibold))
                        .foregroundColor(ESColor.ink)
                }
                .padding(.horizontal, 15)
                .padding(.vertical, 13)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(calibration.beginner ? ESColor.surfaceTinted : Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(calibration.beginner ? ESColor.accent : ESColor.border, lineWidth: 1))
            }
            .buttonStyle(.plain)
            .padding(.bottom, 18)

            VStack(spacing: 11) {
                ForEach(calRows, id: \.label) { row in
                    HStack(spacing: 13) {
                        VStack(alignment: .leading, spacing: 1) {
                            Text(row.label).font(ESFont.sans(14.5, weight: .semibold)).foregroundColor(ESColor.ink)
                            Text(row.unit).font(ESFont.mono(11.5)).foregroundColor(ESColor.muted)
                        }
                        Spacer()
                        Button {
                            var copy = calibration
                            copy[keyPath: row.key] = max(0, copy[keyPath: row.key] - row.step)
                            copy.beginner = false
                            calibration = copy
                        } label: {
                            Text("−")
                                .font(ESFont.sans(20, weight: .semibold))
                                .foregroundColor(ESColor.ink)
                                .frame(width: 38, height: 38)
                                .background(Color.white)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(ESColor.border, lineWidth: 1.5))
                        }
                        .buttonStyle(.plain)

                        Text("\(calibration[keyPath: row.key])")
                            .font(ESFont.mono(18, weight: .semibold))
                            .foregroundColor(ESColor.ink)
                            .frame(width: 46, alignment: .center)

                        Button {
                            var copy = calibration
                            let maxVal = calMax[row.key] ?? 999
                            copy[keyPath: row.key] = min(maxVal, copy[keyPath: row.key] + row.step)
                            copy.beginner = false
                            calibration = copy
                        } label: {
                            Text("+")
                                .font(ESFont.sans(20, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 38, height: 38)
                                .background(ESColor.ink)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(RoundedRectangle(cornerRadius: 15).stroke(ESColor.border, lineWidth: 1))
                }
            }

        }
    }
}
