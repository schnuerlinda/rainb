import SwiftUI

enum BrandPalette {
    static let ink = Color(hex: 0x05082A)
    static let midnight = Color(hex: 0x10163B)
    static let panel = Color(hex: 0x171F4C)
    static let panelSoft = Color(hex: 0x21345F)
    static let rainBlue = Color(hex: 0x1F8CFF)
    static let glowBlue = Color(hex: 0x4BB8FF)
    static let cyan = Color(hex: 0x66E3FF)
    static let gold = Color(hex: 0xF5C95E)
    static let mint = Color(hex: 0x63E6BE)
    static let coral = Color(hex: 0xFF6F91)
    static let white = Color.white
    static let text = Color(hex: 0xF4F7FF)
    static let textSoft = Color(hex: 0xAEB9DF)
    static let textMuted = Color(hex: 0x7180B5)
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}

extension LinearGradient {
    static let rainSurface = LinearGradient(
        colors: [BrandPalette.panel, BrandPalette.panelSoft],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let rainAction = LinearGradient(
        colors: [BrandPalette.rainBlue, BrandPalette.glowBlue],
        startPoint: .leading,
        endPoint: .trailing
    )
}
