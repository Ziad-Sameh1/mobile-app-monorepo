import Foundation

struct PartyMember: Identifiable {
    let id = UUID()
    let name: String
    let rank: String
    let weeklyXP: Int
    let pose: PoseID
    let isCurrentUser: Bool

    var weeklyXPFormatted: String {
        weeklyXP >= 1000
            ? "\(weeklyXP / 1000),\(String(format: "%03d", weeklyXP % 1000))"
            : "\(weeklyXP)"
    }

    static func samples(userName: String) -> [PartyMember] {
        let raw: [(String, String, Int, PoseID)] = [
            (userName, "Rank D", 1240, .handstand),
            ("Rin",    "Rank C", 1980, .pullup),
            ("Goro",   "Rank D", 1120, .dip),
            ("Mei",    "Rank C", 2310, .frontlever),
            ("Tomo",   "Rank E", 640,  .squat),
        ]
        let sorted = raw.sorted { $0.2 > $1.2 }
        return sorted.map { name, rank, xp, pose in
            PartyMember(
                name: name,
                rank: rank,
                weeklyXP: xp,
                pose: pose,
                isCurrentUser: name == userName
            )
        }
    }
}

struct LeaderboardEntry: Identifiable {
    let id = UUID()
    let position: String
    let name: String
    let rank: Rank
    let xpFormatted: String
    let isCurrentUser: Bool

    static func samples(userName: String) -> [LeaderboardEntry] {
        [
            LeaderboardEntry(position: "1",     name: "Akira",           rank: .S, xpFormatted: "42,180", isCurrentUser: false),
            LeaderboardEntry(position: "2",     name: "Lena",            rank: .A, xpFormatted: "38,902", isCurrentUser: false),
            LeaderboardEntry(position: "3",     name: "Dao",             rank: .A, xpFormatted: "37,540", isCurrentUser: false),
            LeaderboardEntry(position: "1,284", name: "\(userName) · you", rank: .D, xpFormatted: "1,240", isCurrentUser: true),
        ]
    }
}

struct Season {
    let number: Int
    let name: String
    let daysRemaining: Int
    let reward: String

    static let current = Season(
        number: 3,
        name: "Ascent of Spring",
        daysRemaining: 11,
        reward: "Wall-breaker title"
    )

    var subtitle: String { "Ends in \(daysRemaining) days · reward: \(reward)" }
}
