import SwiftUI

public struct ParkWindowView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var selectedTab: ParkTab = .today

    public init() {}

    public var body: some View {
        let theme = DinoDeskTheme.current(for: colorScheme)

        ZStack(alignment: .topLeading) {
            theme.background.color
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                DDTopTabs(selection: $selectedTab, theme: theme)
                    .padding(.leading, DesignTokens.Spacing.md)
                    .zIndex(1)

                ParkPaperPanel(theme: theme) {
                    ParkShellPage(tab: selectedTab, theme: theme)
                }
                .offset(y: -DesignTokens.Spacing.xs)
            }
            .padding(.horizontal, DesignTokens.Spacing.xl)
            .padding(.top, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.xl)
        }
        .frame(minWidth: 720, minHeight: 500, alignment: .topLeading)
    }
}

private struct ParkPaperPanel<Content: View>: View {
    let theme: DinoDeskTheme
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(DesignTokens.Spacing.lg)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg, style: .continuous)
                    .fill(theme.surface.color)
            }
            .overlay {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg, style: .continuous)
                    .stroke(theme.border.color.opacity(0.65), lineWidth: 1)
            }
            .shadow(
                color: DesignTokens.Shadows.floating.color.color,
                radius: DesignTokens.Shadows.floating.radius,
                x: DesignTokens.Shadows.floating.x,
                y: DesignTokens.Shadows.floating.y
            )
    }
}

private struct ParkShellPage: View {
    let tab: ParkTab
    let theme: DinoDeskTheme

    var body: some View {
        switch tab {
        case .today:
            TodayShellView(theme: theme)
        case .collection:
            CollectionShellView(theme: theme)
        case .hatch:
            HatchShellView(theme: theme)
        case .settings:
            SettingsShellView(theme: theme)
        }
    }
}

private struct ShellHeader: View {
    let title: String
    let symbolName: String
    let theme: DinoDeskTheme

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            Image(systemName: symbolName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(theme.primary.color)
            Text(title)
                .font(.system(size: DesignTokens.Typography.headingLarge, weight: .semibold))
                .foregroundStyle(theme.textPrimary.color)
            Spacer()
        }
    }
}

private struct TodayShellView: View {
    let theme: DinoDeskTheme

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
            ShellHeader(title: "今日", symbolName: ParkTab.today.systemImageName, theme: theme)

            HStack(spacing: DesignTokens.Spacing.md) {
                ForEach(ParkTodayShellDescriptor.defaultMealCards, id: \.title) { descriptor in
                    MealStatusCardView(descriptor: descriptor, theme: theme)
                }
            }

            PaperCard(theme: theme) {
                HStack(spacing: DesignTokens.Spacing.md) {
                    Image(systemName: "oval.fill")
                        .font(.system(size: 34))
                        .foregroundStyle(theme.accent.color)
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                        EggProgressView(descriptor: ParkTodayShellDescriptor.eggProgress, theme: theme)
                        Text("连续使用天数待读取")
                            .font(.system(size: DesignTokens.Typography.caption, weight: .medium))
                            .foregroundStyle(theme.textSecondary.color)
                    }
                    .foregroundStyle(theme.textPrimary.color)
                }
            }
        }
    }
}

private struct CollectionShellView: View {
    let theme: DinoDeskTheme

    private let dinosaurs = ParkCollectionShellDescriptor.cards(from: SpeciesCatalog.definitions)
    private let columns = [
        GridItem(.flexible(), spacing: DesignTokens.Spacing.md),
        GridItem(.flexible(), spacing: DesignTokens.Spacing.md)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
            ShellHeader(title: "收藏", symbolName: ParkTab.collection.systemImageName, theme: theme)

            LazyVGrid(columns: columns, alignment: .leading, spacing: DesignTokens.Spacing.md) {
                ForEach(dinosaurs, id: \.speciesID) { dinosaur in
                    DinoCardView(descriptor: dinosaur, theme: theme)
                }
            }
        }
    }
}

private struct HatchShellView: View {
    let theme: DinoDeskTheme

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
            ShellHeader(title: "孵化", symbolName: ParkTab.hatch.systemImageName, theme: theme)

            HatchEggPanelView(descriptor: ParkHatchShellDescriptor.empty, theme: theme)
        }
    }
}

private struct SettingsShellView: View {
    let theme: DinoDeskTheme

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
            ShellHeader(title: "设置", symbolName: ParkTab.settings.systemImageName, theme: theme)

            VStack(spacing: DesignTokens.Spacing.sm) {
                ForEach(ParkSettingsShellDescriptor.defaultRows, id: \.title) { descriptor in
                    SettingRowView(descriptor: descriptor, theme: theme)
                }
            }
        }
    }
}
