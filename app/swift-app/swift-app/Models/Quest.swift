import Foundation

struct DailyQuest {
    let skillId: String
    let title: String
    let subtitle: String
    let xpReward: Int
    let sets: Int

    static let sample = DailyQuest(
        skillId: "handstand",
        title: "Freestanding handstand",
        subtitle: "3 holds · scaled to your level",
        xpReward: 120,
        sets: 3
    )
}

struct WeeklyChallenge: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    let progressLabel: String
    let progressFraction: Double

    static let samples: [WeeklyChallenge] = [
        WeeklyChallenge(
            name: "Volume week",
            subtitle: "500 total reps logged",
            progressLabel: "340/500",
            progressFraction: 0.68
        ),
        WeeklyChallenge(
            name: "Hold the line",
            subtitle: "8 minutes of statics",
            progressLabel: "5/8 min",
            progressFraction: 0.63
        ),
    ]
}

struct SideQuest: Identifiable {
    let id = UUID()
    let name: String
    let xpReward: Int

    var xpLabel: String { "+\(xpReward) XP" }

    static let samples: [SideQuest] = [
        SideQuest(name: "Log a pull-up set",    xpReward: 30),
        SideQuest(name: "30s hollow hold",       xpReward: 25),
        SideQuest(name: "Mobility: wrist prep", xpReward: 15),
    ]
}
