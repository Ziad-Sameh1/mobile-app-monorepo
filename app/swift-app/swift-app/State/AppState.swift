import SwiftUI
import Combine

enum AppPhase: Equatable {
    case splash
    case onboarding
    case app
}

enum AppTab: String, CaseIterable {
    case home, progress, quests, party, profile
}

enum AppOverlay: Equatable {
    case detail(String)
    case session(String)
    case unlock
}

@MainActor
class AppState: ObservableObject {
    @Published var phase: AppPhase = .splash
    @Published var activeTab: AppTab = .home
    @Published var overlay: AppOverlay? = nil

    @Published var onboarding = OnboardingState()
    @Published var session: SessionState = SessionState()
    @Published var userProgress = UserProgress()

    @Published var remindersOn: Bool = true
    @Published var toastMessage: String? = nil
    @Published var countdownSeconds: Int = 8 * 3600 + 24 * 60 + 11

    private var splashTask: Task<Void, Never>?
    private var toastTask: Task<Void, Never>?
    private var countdownTimer: Timer?
    private var cancellables = Set<AnyCancellable>()
    private var sessionCancellable: AnyCancellable?

    init() {
        // Forward sub-state objectWillChange so SwiftUI views re-render on nested mutations
        onboarding.objectWillChange
            .sink { [weak self] _ in self?.objectWillChange.send() }
            .store(in: &cancellables)
        subscribeToSession()
        startSplash()
        startCountdown()
    }

    private func subscribeToSession() {
        sessionCancellable = session.objectWillChange
            .sink { [weak self] _ in self?.objectWillChange.send() }
    }

    // MARK: - Phase

    private func startSplash() {
        splashTask = Task {
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            guard !Task.isCancelled else { return }
            phase = .onboarding
        }
    }

    func enterApp() {
        phase = .app
        activeTab = .home
        overlay = nil
    }

    func replayOnboarding() {
        onboarding = OnboardingState()
        phase = .onboarding
        overlay = nil
    }

    // MARK: - Navigation

    func navigate(to tab: AppTab) {
        activeTab = tab
        overlay = nil
    }

    func openSkillDetail(_ skillId: String) {
        overlay = .detail(skillId)
    }

    func closeDetail() {
        overlay = nil
    }

    func startSession(for skillId: String) {
        let skill = Skill.find(skillId)
        let mode: SessionMode = (skill?.mode == .path && skillId == "handstand") ? .hold : .reps
        session = SessionState(skillId: skillId, mode: mode)
        subscribeToSession()
        overlay = .session(skillId)
    }

    func exitSession() {
        session.exit()
        let skillId = session.skillId
        let handstandReady = skillProgress(for: "handstand").skillTestReady && skillId == "handstand"
        overlay = handstandReady ? .detail("handstand") : nil
    }

    func finishSession() {
        session.exit()
        let skillId = session.skillId
        if skillId == "handstand" {
            var sp = skillProgress(for: "handstand")
            sp.clearedCount = 5
            sp.skillTestReady = true
            userProgress.skillProgress["handstand"] = sp
            overlay = .detail("handstand")
        } else {
            overlay = .detail(skillId)
            toast("Logged — nice work · +XP banked")
        }
    }

    func takeSkillTest(for skillId: String) {
        userProgress.levelUp()
        var sp = skillProgress(for: skillId)
        sp.mastered = true
        userProgress.skillProgress[skillId] = sp
        overlay = .unlock
    }

    func closeUnlock() {
        overlay = nil
        activeTab = .home
    }

    // MARK: - Skill progress helpers

    func skillProgress(for id: String) -> SkillProgress {
        userProgress.skillProgress[id] ?? SkillProgress(id: id)
    }

    var handstandMastered: Bool {
        skillProgress(for: "handstand").mastered
    }

    // MARK: - Toast

    func toast(_ message: String) {
        toastMessage = message
        toastTask?.cancel()
        toastTask = Task {
            try? await Task.sleep(nanoseconds: 2_400_000_000)
            guard !Task.isCancelled else { return }
            toastMessage = nil
        }
    }

    // MARK: - Countdown

    private func startCountdown() {
        countdownTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.countdownSeconds = max(0, self.countdownSeconds - 1)
            }
        }
    }

    var formattedCountdown: String {
        let h = countdownSeconds / 3600
        let m = (countdownSeconds % 3600) / 60
        let s = countdownSeconds % 60
        return String(format: "%02d:%02d:%02d", h, m, s)
    }

    deinit {
        countdownTimer?.invalidate()
    }
}
