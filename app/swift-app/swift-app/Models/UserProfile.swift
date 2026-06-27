import Foundation

enum UnitSystem: String, CaseIterable, Codable {
    case metric   = "metric"
    case imperial = "imperial"

    var heightLabel: String { self == .metric ? "cm · kg" : "ft · lb" }
}

struct UserProfile: Codable {
    var name: String
    var avatarPoseIndex: Int
    var unitSystem: UnitSystem
    var heightCm: Int
    var weightKg: Int
    var goals: [String]
    var equipment: [String]
    var daysPerWeek: Int
    var reminderTime: String

    static let `default` = UserProfile(
        name: "Hunter",
        avatarPoseIndex: 0,
        unitSystem: .metric,
        heightCm: 174,
        weightKg: 70,
        goals: [],
        equipment: [],
        daysPerWeek: 4,
        reminderTime: "7:00 AM"
    )
}

extension UserProfile {
    var formattedHeight: String {
        if unitSystem == .metric {
            return "\(heightCm) cm"
        } else {
            let totalInches = Double(heightCm) / 2.54
            let feet = Int(totalInches / 12)
            let inches = Int(totalInches.truncatingRemainder(dividingBy: 12))
            return "\(feet)′\(inches)″"
        }
    }

    var formattedWeight: String {
        if unitSystem == .metric {
            return "\(weightKg) kg"
        } else {
            return "\(Int(Double(weightKg) * 2.205)) lb"
        }
    }
}

struct CalibrationData: Codable {
    var pushups: Int  = 0
    var pullups: Int  = 0
    var dips: Int     = 0
    var squats: Int   = 0
    var plankSec: Int = 10
    var beginner: Bool = true

    static let zero = CalibrationData(
        pushups: 0, pullups: 0, dips: 0, squats: 0, plankSec: 10, beginner: true
    )
}

let availableGoals = [
    "First pull-up", "Handstand", "Muscle-up", "Front lever",
    "Planche", "Get stronger", "Lose fat", "Just for fun",
]

struct EquipmentOption: Identifiable {
    let id: String
    let label: String
    let description: String
    let pose: PoseID
}

let availableEquipment: [EquipmentOption] = [
    EquipmentOption(id: "none",        label: "None — floor only",     description: "Bodyweight basics & statics",        pose: .pushup),
    EquipmentOption(id: "pullup_bar",  label: "Pull-up bar",           description: "Unlocks pulls, levers, muscle-up",   pose: .pullup),
    EquipmentOption(id: "rings",       label: "Rings / parallettes",   description: "Dips, planche, ring work",           pose: .dip),
]

let avatarPoses: [PoseID] = [.handstand, .pullup, .squat, .frontlever, .pushup, .dip]

let reminderTimes = ["6:00 AM", "7:00 AM", "12:00 PM", "6:00 PM", "8:30 PM"]
