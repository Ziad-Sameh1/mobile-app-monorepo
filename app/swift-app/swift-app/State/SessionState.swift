import Foundation
import Combine

enum SessionMode {
    case hold   // timed hold
    case reps   // manual rep count
}

@MainActor
class SessionState: ObservableObject {
    let skillId: String
    let mode: SessionMode

    @Published var setIndex: Int = 0
    @Published var holding: Bool = false
    @Published var elapsed: Double = 0
    @Published var reps: Int

    @Published var xpFlashAmount: String = ""
    @Published var showXPFlash: Bool = false

    private var holdTimer: Timer?
    private var xpTask: Task<Void, Never>?

    init(skillId: String = "handstand", mode: SessionMode = .hold) {
        self.skillId = skillId
        self.mode = mode
        self.reps = 0
    }

    var isDone: Bool { setIndex >= 3 }
    var setHuman: Int { min(setIndex + 1, 3) }

    var timerText: String {
        isDone ? "10.0" : String(format: "%.1f", elapsed)
    }

    var actionLabel: String {
        if mode == .hold {
            return holding ? "Stop & log hold" : "Start hold"
        }
        return "Log set"
    }

    var sessionHint: String {
        if isDone { return "session complete" }
        return holding ? "hold steady…" : "press & balance"
    }

    var targetLabel: String {
        let skill = Skill.find(skillId)
        if mode == .hold { return "target 10s" }
        return "aim for \(skill?.sessionTarget ?? 10) reps"
    }

    func primaryAction() -> Int {
        if mode == .hold {
            return toggleHold()
        } else {
            return logRepSet()
        }
    }

    private func toggleHold() -> Int {
        if holding {
            stopHold()
            setIndex += 1
            elapsed = 0
            return 60
        } else {
            holding = true
            elapsed = 0
            holdTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
                Task { @MainActor [weak self] in
                    self?.elapsed = ((self?.elapsed ?? 0) + 0.1).rounded(toPlaces: 1)
                }
            }
            return 0
        }
    }

    private func stopHold() {
        holdTimer?.invalidate()
        holdTimer = nil
        holding = false
    }

    private func logRepSet() -> Int {
        setIndex += 1
        reps = 0
        return 50
    }

    func exit() {
        stopHold()
    }

    func incrementReps() { reps += 1 }
    func decrementReps() { reps = max(0, reps - 1) }

    deinit {
        holdTimer?.invalidate()
    }
}

private extension Double {
    func rounded(toPlaces places: Int) -> Double {
        let multiplier = pow(10.0, Double(places))
        return (self * multiplier).rounded() / multiplier
    }
}
