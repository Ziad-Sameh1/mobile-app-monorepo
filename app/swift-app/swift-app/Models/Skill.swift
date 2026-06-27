import Foundation

enum SkillStat: String, Codable {
    case strength  = "STRENGTH"
    case power     = "POWER"
    case control   = "CONTROL"
    case endurance = "ENDURANCE"
}

enum SkillMode: String, Codable {
    case path   // progresson tree with sub-exercises
    case reps   // single movement logged as rep sets
}

struct SubExercise: Identifiable, Codable {
    let id: UUID
    let name: String
    let target: String
    let best: String

    init(name: String, target: String, best: String) {
        self.id = UUID()
        self.name = name
        self.target = target
        self.best = best
    }
}

struct Skill: Identifiable {
    let id: String
    let name: String
    let stat: SkillStat
    let mode: SkillMode
    let pose: PoseID
    let description: String
    let prerequisiteNote: String?

    // path mode
    let subExercises: [SubExercise]

    // reps mode
    let personalBest: String?
    let masteryTarget: String?
    let sessionTarget: Int?      // rep target per set in a session
}

// MARK: - Computed

extension Skill {
    var totalSubExercises: Int { subExercises.count }
    var isMasterable: Bool { mode == .reps || !subExercises.isEmpty }
}

// MARK: - Catalogue

extension Skill {
    static let all: [Skill] = [
        Skill(
            id: "handstand",
            name: "Handstand",
            stat: .control,
            mode: .path,
            pose: .handstand,
            description: "Balance your full bodyweight on your hands. The keystone of every press, lever and freestanding skill.",
            prerequisiteNote: "Prerequisites met · Pull-up ×8, Push-up ×10",
            subExercises: [
                SubExercise(name: "Push-up",                target: "10 clean", best: "18 reps"),
                SubExercise(name: "Pike push-up",           target: "8 reps",   best: "9 reps"),
                SubExercise(name: "Wall handstand hold",    target: "30s",       best: "34s"),
                SubExercise(name: "Wall handstand push-up", target: "5 reps",   best: "6 reps"),
                SubExercise(name: "Freestanding handstand", target: "10s hold", best: "4s"),
            ],
            personalBest: nil, masteryTarget: nil, sessionTarget: nil
        ),
        Skill(
            id: "pushup",
            name: "Push-up",
            stat: .strength,
            mode: .reps,
            pose: .pushup,
            description: "Your pressing foundation — straight line head to heels, full lockout.",
            prerequisiteNote: nil,
            subExercises: [],
            personalBest: "18 reps", masteryTarget: "10 reps", sessionTarget: 15
        ),
        Skill(
            id: "pullup",
            name: "Pull-up",
            stat: .strength,
            mode: .reps,
            pose: .pullup,
            description: "Vertical pulling base. Dead hang to chin over the bar, no kip.",
            prerequisiteNote: nil,
            subExercises: [],
            personalBest: "11 reps", masteryTarget: "8 reps", sessionTarget: 10
        ),
        Skill(
            id: "dip",
            name: "Dip",
            stat: .strength,
            mode: .reps,
            pose: .dip,
            description: "Pressing depth and lockout strength on parallel bars.",
            prerequisiteNote: nil,
            subExercises: [],
            personalBest: "14 reps", masteryTarget: "10 reps", sessionTarget: 12
        ),
        Skill(
            id: "squat",
            name: "Squat",
            stat: .endurance,
            mode: .reps,
            pose: .squat,
            description: "Lower-body engine — hip crease below the knee each rep.",
            prerequisiteNote: nil,
            subExercises: [],
            personalBest: "40 reps", masteryTarget: "30 reps", sessionTarget: 30
        ),
        Skill(
            id: "muscleup",
            name: "Muscle-up",
            stat: .power,
            mode: .path,
            pose: .muscleup,
            description: "Pull explosively, transition over the bar, press out. The bridge from pull to push.",
            prerequisiteNote: "Requires · Pull-up ×10, Dip ×10",
            subExercises: [
                SubExercise(name: "Pull-up ×10",          target: "10 clean", best: "11 reps"),
                SubExercise(name: "Chest-to-bar pull-up", target: "5 reps",   best: "2 reps"),
                SubExercise(name: "High (waist) pull-up", target: "3 reps",   best: "0"),
                SubExercise(name: "Muscle-up",            target: "1 rep",    best: "0"),
            ],
            personalBest: nil, masteryTarget: nil, sessionTarget: nil
        ),
        Skill(
            id: "frontlever",
            name: "Front lever",
            stat: .control,
            mode: .path,
            pose: .frontlever,
            description: "A horizontal hang in full-body tension — the signature pulling static.",
            prerequisiteNote: "Requires · Pull-up ×8, Hollow hold 30s",
            subExercises: [
                SubExercise(name: "Tuck front lever",      target: "15s",    best: "12s"),
                SubExercise(name: "Advanced tuck",         target: "10s",    best: "0"),
                SubExercise(name: "Straddle / one-leg",   target: "6–8s",   best: "0"),
                SubExercise(name: "Full front lever",      target: "5s",     best: "0"),
            ],
            personalBest: nil, masteryTarget: nil, sessionTarget: nil
        ),
        Skill(
            id: "planche",
            name: "Planche",
            stat: .power,
            mode: .path,
            pose: .pushup,
            description: "The ultimate pushing static — entire body horizontal, arms straight.",
            prerequisiteNote: "Requires · Muscle-up, Handstand",
            subExercises: [],
            personalBest: nil, masteryTarget: nil, sessionTarget: nil
        ),
        Skill(
            id: "pistolsquat",
            name: "Pistol squat",
            stat: .endurance,
            mode: .reps,
            pose: .squat,
            description: "Single-leg full squat — strength, balance and mobility in one.",
            prerequisiteNote: "Requires · Squat ×30",
            subExercises: [],
            personalBest: nil, masteryTarget: nil, sessionTarget: nil
        ),
    ]

    static func find(_ id: String) -> Skill? {
        all.first { $0.id == id }
    }
}
