import SwiftUI
import Combine

@MainActor
class OnboardingState: ObservableObject {
    @Published var step: Int = 0

    // step 1
    @Published var profile = UserProfile.default
    @Published var calibration = CalibrationData()

    // derived
    var showHeader: Bool { step >= 1 && step <= 6 }
    var progress: Double { min(Double(step) / 6.0, 1.0) }
    var stepLabel: String { "\(min(step, 6)) / 6" }

    // step visibility
    var isWelcome:   Bool { step == 0 }
    var isBasics:    Bool { step == 1 }
    var isAvatar:    Bool { step == 2 }
    var isGoals:     Bool { step == 3 }
    var isEquipment: Bool { step == 4 }
    var isCalibrate: Bool { step == 5 }
    var isSchedule:  Bool { step == 6 }
    var isLoading:   Bool { step == 7 }
    var isResults:   Bool { step == 8 }
    var isStandard:  Bool { step >= 1 && step <= 6 }

    private var loaderTask: Task<Void, Never>?

    func advance() {
        guard step < 8 else { return }
        let next = step + 1
        withAnimation(.easeInOut(duration: 0.25)) {
            step = next
        }
        if next == 7 {
            loaderTask?.cancel()
            loaderTask = Task {
                try? await Task.sleep(nanoseconds: 2_300_000_000)
                if !Task.isCancelled {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        step = 8
                    }
                }
            }
        }
    }

    func back() {
        guard step > 1 else { return }
        withAnimation(.easeInOut(duration: 0.25)) {
            step = (step == 8) ? 6 : step - 1
        }
    }

    func setBeginner(_ on: Bool) {
        calibration.beginner = on
        if on {
            calibration = CalibrationData.zero
        } else {
            calibration = CalibrationData(pushups: 12, pullups: 5, dips: 8, squats: 25, plankSec: 30, beginner: false)
        }
    }

    func toggleGoal(_ goal: String) {
        if profile.goals.contains(goal) {
            profile.goals.removeAll { $0 == goal }
        } else {
            profile.goals.append(goal)
        }
    }

    func toggleEquipment(_ id: String) {
        let label = availableEquipment.first { $0.id == id }?.label ?? id
        if profile.equipment.contains(label) {
            profile.equipment.removeAll { $0 == label }
        } else {
            profile.equipment.append(label)
        }
    }
}
