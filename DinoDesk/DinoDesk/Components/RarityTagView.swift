import SwiftUI

public struct RarityTagDescriptor: Equatable, Sendable {
    public let rarity: DinosaurRarity
    public let title: String
    public let foreground: DDColorToken
    public let background: DDColorToken
    public let backgroundOpacity: Double

    public static func descriptor(
        for rarity: DinosaurRarity,
        theme _: DinoDeskTheme
    ) -> RarityTagDescriptor {
        switch rarity {
        case .common:
            RarityTagDescriptor(
                rarity: rarity,
                title: "普通",
                foreground: DesignTokens.Colors.textPrimary,
                background: DesignTokens.Colors.primaryMossMuted,
                backgroundOpacity: 1
            )
        case .rare:
            RarityTagDescriptor(
                rarity: rarity,
                title: "稀有",
                foreground: DesignTokens.Colors.textPrimary,
                background: DesignTokens.Colors.softBlue,
                backgroundOpacity: 1
            )
        case .ultraRare:
            RarityTagDescriptor(
                rarity: rarity,
                title: "超稀有",
                foreground: DesignTokens.Colors.textPrimary,
                background: DesignTokens.Colors.accentAmber,
                backgroundOpacity: 1
            )
        }
    }
}

public struct RarityTagView: View {
    private let descriptor: RarityTagDescriptor

    public init(rarity: DinosaurRarity, theme: DinoDeskTheme) {
        self.descriptor = RarityTagDescriptor.descriptor(for: rarity, theme: theme)
    }

    public var body: some View {
        Text(descriptor.title)
            .font(.system(size: DesignTokens.Typography.caption, weight: .semibold))
            .foregroundStyle(descriptor.foreground.color)
            .padding(.horizontal, DesignTokens.Spacing.sm)
            .frame(minHeight: 24)
            .background {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                    .fill(descriptor.background.color.opacity(descriptor.backgroundOpacity))
            }
            .accessibilityLabel("稀有度：\(descriptor.title)")
    }
}
