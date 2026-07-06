import SwiftUI

public struct DinoDeskTheme: Equatable, Sendable {
    public let background: DDColorToken
    public let surface: DDColorToken
    public let elevatedSurface: DDColorToken
    public let primary: DDColorToken
    public let accent: DDColorToken
    public let textPrimary: DDColorToken
    public let textSecondary: DDColorToken
    public let border: DDColorToken

    public static let light = DinoDeskTheme(
        background: DesignTokens.Colors.parkBackground,
        surface: DesignTokens.Colors.paperSurface,
        elevatedSurface: DesignTokens.Colors.elevatedPaper,
        primary: DesignTokens.Colors.primaryMoss,
        accent: DesignTokens.Colors.accentAmber,
        textPrimary: DesignTokens.Colors.textPrimary,
        textSecondary: DesignTokens.Colors.textSecondary,
        border: DesignTokens.Colors.border
    )

    public static let dark = DinoDeskTheme(
        background: DesignTokens.Colors.darkParkBackground,
        surface: DesignTokens.Colors.darkPaperSurface,
        elevatedSurface: DesignTokens.Colors.darkElevatedPaper,
        primary: DesignTokens.Colors.primaryMossMuted,
        accent: DesignTokens.Colors.accentAmber,
        textPrimary: DesignTokens.Colors.darkTextPrimary,
        textSecondary: DesignTokens.Colors.darkTextSecondary,
        border: DesignTokens.Colors.darkBorder
    )

    public static func current(for colorScheme: ColorScheme) -> DinoDeskTheme {
        colorScheme == .dark ? .dark : .light
    }
}
