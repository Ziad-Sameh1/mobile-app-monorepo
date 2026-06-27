import SwiftUI

enum ESColor {
    static let background   = Color(hex: "FAF9F5")
    static let ink          = Color(hex: "191919")
    static let accent       = Color(hex: "CC785C")
    static let accentDeep   = Color(hex: "A65A40")
    static let accentLight  = Color(hex: "D4A27F")
    static let border       = Color(hex: "E8E5DD")
    static let muted        = Color(hex: "A29C90")
    static let mutedText    = Color(hex: "6B6862")
    static let surface      = Color.white
    static let surfaceMuted = Color(hex: "F0EEE6")
    static let surfaceTinted = Color(hex: "FBF6EC")
    static let gold         = Color(hex: "B08D57")
    static let green        = Color(hex: "4F9D69")
    static let greenLight   = Color(hex: "E7F2EB")
    static let blue         = Color(hex: "3D7DFF")
    static let blueLight    = Color(hex: "7FA8FF")
    static let inputBg      = Color(hex: "EEEBE2")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:  (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:  (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:  (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB,
                  red: Double(r) / 255,
                  green: Double(g) / 255,
                  blue: Double(b) / 255,
                  opacity: Double(a) / 255)
    }
}
