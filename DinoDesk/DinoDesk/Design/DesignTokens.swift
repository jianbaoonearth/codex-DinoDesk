import SwiftUI

public struct DDColorToken: Equatable, Sendable {
    public let hex: Int
    public let opacity: Double

    public init(hex: Int, opacity: Double = 1) {
        self.hex = hex
        self.opacity = opacity
    }

    public var color: Color {
        Color(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

public struct DDShadowToken: Equatable, Sendable {
    public let color: DDColorToken
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat

    public init(color: DDColorToken, radius: CGFloat, x: CGFloat, y: CGFloat) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
    }
}

public enum DesignTokens {
    public enum Colors {
        public static let parkBackground = DDColorToken(hex: 0xFFF7E8)
        public static let paperSurface = DDColorToken(hex: 0xFFFDF6)
        public static let elevatedPaper = DDColorToken(hex: 0xF8EEDC)
        public static let primaryMoss = DDColorToken(hex: 0x5F7F2F)
        public static let primaryMossMuted = DDColorToken(hex: 0x9CAF62)
        public static let accentAmber = DDColorToken(hex: 0xD9A62E)
        public static let softBlue = DDColorToken(hex: 0xAFC8D7)
        public static let success = DDColorToken(hex: 0x6F8F3A)
        public static let warning = DDColorToken(hex: 0xC89132)
        public static let danger = DDColorToken(hex: 0xA95A42)
        public static let textPrimary = DDColorToken(hex: 0x332D22)
        public static let textSecondary = DDColorToken(hex: 0x786E5F)
        public static let border = DDColorToken(hex: 0xCDBE9E)

        public static let darkParkBackground = DDColorToken(hex: 0x202419)
        public static let darkPaperSurface = DDColorToken(hex: 0x2B2D22)
        public static let darkElevatedPaper = DDColorToken(hex: 0x36382B)
        public static let darkTextPrimary = DDColorToken(hex: 0xF4EBD8)
        public static let darkTextSecondary = DDColorToken(hex: 0xBEB49F)
        public static let darkBorder = DDColorToken(hex: 0x5C5A47)
    }

    public enum Typography {
        public static let headingLarge: CGFloat = 28
        public static let headingMedium: CGFloat = 20
        public static let body: CGFloat = 15
        public static let caption: CGFloat = 12
    }

    public enum Spacing {
        public static let xs: CGFloat = 6
        public static let sm: CGFloat = 10
        public static let md: CGFloat = 16
        public static let lg: CGFloat = 24
        public static let xl: CGFloat = 32
    }

    public enum Radius {
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 14
        public static let lg: CGFloat = 22
    }

    public enum Shadows {
        public static let paper = DDShadowToken(
            color: DDColorToken(hex: 0x4C3F2B, opacity: 0.14),
            radius: 12,
            x: 0,
            y: 6
        )
        public static let floating = DDShadowToken(
            color: DDColorToken(hex: 0x2F291F, opacity: 0.18),
            radius: 18,
            x: 0,
            y: 10
        )
    }
}
