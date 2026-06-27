import SwiftUI

enum ESFont {
    static func serif(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    static func sans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    static func mono(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}

extension View {
    func esSerif(_ size: CGFloat, weight: Font.Weight = .regular) -> some View {
        self.font(ESFont.serif(size, weight: weight))
    }

    func esSans(_ size: CGFloat, weight: Font.Weight = .regular) -> some View {
        self.font(ESFont.sans(size, weight: weight))
    }

    func esMono(_ size: CGFloat, weight: Font.Weight = .regular) -> some View {
        self.font(ESFont.mono(size, weight: weight))
    }
}
