import Foundation

enum Rank: String, Codable, CaseIterable {
    case E, D, C, B, A, S

    var color: String {
        switch self {
        case .S: return "E3B341"
        case .A: return "7C6BD6"
        case .B: return "4F9D69"
        case .C: return "9AA0A6"
        case .D: return "B08D57"
        case .E: return "A29C90"
        }
    }

    var next: Rank? {
        let all = Rank.allCases
        guard let idx = all.firstIndex(of: self), idx + 1 < all.count else { return nil }
        return all[idx + 1]
    }
}

struct SkillProgress: Identifiable, Codable {
    var id: String
    var clearedCount: Int  = 0
    var mastered: Bool     = false
    var skillTestReady: Bool = false
}

struct AttributeStats: Codable {
    var strength: Int  = 28
    var power: Int     = 18
    var control: Int   = 22
    var mobility: Int  = 25
    var endurance: Int = 20

    var asNamedPairs: [(name: String, value: Int)] {
        [
            ("Strength", strength),
            ("Power", power),
            ("Control", control),
            ("Mobility", mobility),
            ("Endurance", endurance),
        ]
    }

    var normalized: [String: Double] {
        Dictionary(uniqueKeysWithValues: asNamedPairs.map { ($0.name, Double($0.value) / 100.0) })
    }
}

struct UserProgress: Codable {
    var level: Int      = 1
    var xp: Int         = 0
    var xpMax: Int      = 1000
    var rank: Rank      = .E
    var attributes: AttributeStats = AttributeStats()
    var skillProgress: [String: SkillProgress] = [:]
    var streakDays: Int = 0
    var graceDaysLeft: Int = 2

    var xpPercent: Double { Double(xp) / Double(xpMax) }

    mutating func addXP(_ amount: Int) {
        xp = min(xpMax, xp + amount)
    }

    mutating func levelUp() {
        level += 1
        xp = 120
    }
}

struct PersonalRecord: Identifiable {
    let id = UUID()
    let label: String
    let subtitle: String
    let value: String
    let history: [Int]

    static let samples: [PersonalRecord] = [
        PersonalRecord(label: "Max push-ups",          subtitle: "last 6 sessions",  value: "18",  history: [12,13,14,15,16,18]),
        PersonalRecord(label: "Longest handstand hold", subtitle: "wall-supported",  value: "34s", history: [18,22,25,28,30,34]),
        PersonalRecord(label: "Max pull-ups",           subtitle: "strict",          value: "11",  history: [7,8,8,9,10,11]),
        PersonalRecord(label: "Bodyweight",             subtitle: "trend · kg",      value: "70",  history: [73,72,72,71,70,70]),
    ]
}

let streakPattern: [Bool] = [true,true,false,true,true,true,true,false,true,true,true,true,true,true]
