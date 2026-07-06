import SwiftUI

public struct HatchProbabilityDescriptor: Equatable, Sendable {
    public let rarity: DinosaurRarity
    public let title: String
    public let valueText: String

    public init(rarity: DinosaurRarity, title: String, valueText: String) {
        self.rarity = rarity
        self.title = title
        self.valueText = valueText
    }
}

public struct HatchEggPanelDescriptor: Equatable, Sendable {
    public let title: String
    public let eggCount: Int?
    public let progress: EggProgressDescriptor
    public let buttonTitle: String
    public let fragmentText: String
    public let probabilities: [HatchProbabilityDescriptor]

    public init(
        title: String,
        eggCount: Int?,
        progress: EggProgressDescriptor,
        buttonTitle: String,
        fragmentText: String,
        probabilities: [HatchProbabilityDescriptor]
    ) {
        self.title = title
        self.eggCount = eggCount
        self.progress = progress
        self.buttonTitle = buttonTitle
        self.fragmentText = fragmentText
        self.probabilities = probabilities
    }

    public var eggCountText: String {
        guard let eggCount else {
            return "蛋数待读取"
        }
        return "\(eggCount) 枚蛋"
    }

    public var canHatch: Bool {
        guard let eggCount else {
            return false
        }
        return eggCount > 0
    }
}

public struct HatchEggPanelView: View {
    private let descriptor: HatchEggPanelDescriptor
    private let theme: DinoDeskTheme

    public init(descriptor: HatchEggPanelDescriptor, theme: DinoDeskTheme) {
        self.descriptor = descriptor
        self.theme = theme
    }

    public var body: some View {
        PaperCard(theme: theme) {
            VStack(spacing: DesignTokens.Spacing.lg) {
                header
                eggStage
                EggProgressView(descriptor: descriptor.progress, theme: theme)
                    .frame(maxWidth: 360)
                actionRow
                probabilityRows
            }
            .frame(maxWidth: .infinity)
        }
        .accessibilityElement(children: .contain)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                Text(descriptor.title)
                    .font(.system(size: DesignTokens.Typography.headingLarge, weight: .semibold))
                    .foregroundStyle(theme.textPrimary.color)
                Text(descriptor.eggCountText)
                    .font(.system(size: DesignTokens.Typography.body, weight: .medium))
                    .foregroundStyle(theme.textSecondary.color)
            }

            Spacer()

            Text(descriptor.fragmentText)
                .font(.system(size: DesignTokens.Typography.caption, weight: .semibold))
                .foregroundStyle(theme.textSecondary.color)
                .padding(.horizontal, DesignTokens.Spacing.sm)
                .frame(minHeight: 26)
                .background {
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                        .fill(theme.elevatedSurface.color)
                }
        }
    }

    private var eggStage: some View {
        ZStack {
            Ellipse()
                .fill(theme.elevatedSurface.color)
                .frame(width: 230, height: 72)
                .offset(y: 82)
            Image(systemName: "oval.fill")
                .font(.system(size: 132))
                .foregroundStyle(theme.accent.color.opacity(0.88))
            Image(systemName: "leaf.fill")
                .font(.system(size: 26, weight: .semibold))
                .foregroundStyle(theme.primary.color.opacity(0.68))
                .offset(x: 30, y: -34)
        }
        .frame(height: 180)
        .accessibilityLabel("恐龙蛋")
    }

    private var actionRow: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            DDButton(
                descriptor.buttonTitle,
                systemImageName: "sparkles",
                variant: .primary,
                isEnabled: descriptor.canHatch,
                theme: theme
            ) {}

            DDButton(
                "兑换",
                systemImageName: "square.stack.3d.up.fill",
                variant: .secondary,
                isEnabled: false,
                theme: theme
            ) {}
        }
    }

    private var probabilityRows: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            ForEach(descriptor.probabilities, id: \.title) { item in
                HStack(spacing: DesignTokens.Spacing.xs) {
                    RarityTagView(rarity: item.rarity, theme: theme)
                    Text(item.valueText)
                        .font(.system(size: DesignTokens.Typography.caption, weight: .semibold))
                        .foregroundStyle(theme.textSecondary.color)
                }
            }
        }
    }
}
