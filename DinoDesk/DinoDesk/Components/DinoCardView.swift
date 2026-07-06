import SwiftUI

public struct DinoCardDescriptor: Equatable, Sendable {
    public let speciesID: String
    public let name: String
    public let rarity: DinosaurRarity
    public let era: String
    public let diet: String
    public let bodySizeLevel: Int
    public let personality: String
    public let summary: String
    public let ownedCount: Int?
    public let isOnDesk: Bool?

    public init(
        species: DinosaurSpeciesDefinition,
        ownedCount: Int? = nil,
        isOnDesk: Bool? = nil
    ) {
        self.speciesID = species.id
        self.name = species.name
        self.rarity = species.rarity
        self.era = species.era
        self.diet = species.diet
        self.bodySizeLevel = species.bodySizeLevel
        self.personality = species.personality
        self.summary = species.cardText
        self.ownedCount = ownedCount
        self.isOnDesk = isOnDesk
    }

    public var ownershipText: String {
        guard let ownedCount else {
            return "收藏待读取"
        }
        return "拥有 \(ownedCount) 只"
    }

    public var deskStateText: String {
        guard let isOnDesk else {
            return "上桌状态待读取"
        }
        return isOnDesk ? "已上桌" : "未上桌"
    }

    public var bodySizeText: String {
        "体型 \(bodySizeLevel)"
    }
}

public struct DinoCardView: View {
    private let descriptor: DinoCardDescriptor
    private let theme: DinoDeskTheme

    public init(descriptor: DinoCardDescriptor, theme: DinoDeskTheme) {
        self.descriptor = descriptor
        self.theme = theme
    }

    public var body: some View {
        PaperCard(theme: theme) {
            HStack(alignment: .top, spacing: DesignTokens.Spacing.md) {
                artworkPlaceholder

                VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                    HStack(alignment: .firstTextBaseline, spacing: DesignTokens.Spacing.sm) {
                        Text(descriptor.name)
                            .font(.system(size: DesignTokens.Typography.headingMedium, weight: .semibold, design: .rounded))
                            .foregroundStyle(theme.textPrimary.color)
                        RarityTagView(rarity: descriptor.rarity, theme: theme)
                        Spacer(minLength: 0)
                    }

                    Text(descriptor.personality)
                        .font(.system(size: DesignTokens.Typography.caption, weight: .medium))
                        .foregroundStyle(theme.textSecondary.color)

                    HStack(spacing: DesignTokens.Spacing.sm) {
                        infoPill(descriptor.ownershipText)
                        infoPill(descriptor.deskStateText)
                    }

                    Text(descriptor.summary)
                        .font(.system(size: DesignTokens.Typography.caption, weight: .regular))
                        .foregroundStyle(theme.textSecondary.color)
                        .lineLimit(3)
                }
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var artworkPlaceholder: some View {
        RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
            .fill(theme.elevatedSurface.color)
            .frame(width: 82, height: 82)
            .overlay {
                Image(systemName: "pawprint.fill")
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(theme.primary.color.opacity(0.72))
            }
            .overlay(alignment: .bottomTrailing) {
                Text(descriptor.bodySizeText)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(theme.textSecondary.color)
                    .padding(.horizontal, DesignTokens.Spacing.xs)
                    .frame(minHeight: 18)
                    .background {
                        RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                            .fill(theme.surface.color)
                    }
                    .offset(x: DesignTokens.Spacing.xs, y: DesignTokens.Spacing.xs)
            }
    }

    private func infoPill(_ text: String) -> some View {
        Text(text)
            .font(.system(size: DesignTokens.Typography.caption, weight: .medium))
            .foregroundStyle(theme.textSecondary.color)
            .padding(.horizontal, DesignTokens.Spacing.sm)
            .frame(minHeight: 24)
            .background {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                    .fill(theme.elevatedSurface.color)
            }
    }
}
