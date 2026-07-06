import SwiftUI

public struct DDTopTabs: View {
    @Binding private var selection: ParkTab
    private let theme: DinoDeskTheme

    public init(selection: Binding<ParkTab>, theme: DinoDeskTheme) {
        self._selection = selection
        self.theme = theme
    }

    public static func select(_ tab: ParkTab, selection: Binding<ParkTab>) {
        selection.wrappedValue = tab
    }

    public var body: some View {
        HStack(alignment: .bottom, spacing: DesignTokens.Spacing.sm) {
            ForEach(ParkTab.allCases) { tab in
                Button {
                    Self.select(tab, selection: $selection)
                } label: {
                    tabLabel(for: tab)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.accessibilityLabel)
                .accessibilityValue(selection == tab ? "已选中" : "")
            }
        }
        .padding(.horizontal, DesignTokens.Spacing.sm)
        .padding(.top, DesignTokens.Spacing.xs)
    }

    private func tabLabel(for tab: ParkTab) -> some View {
        let isSelected = selection == tab

        return HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: tab.systemImageName)
                .font(.system(size: 15, weight: .semibold))
            Text(tab.title)
                .font(.system(size: DesignTokens.Typography.body, weight: .semibold))
        }
        .foregroundStyle((isSelected ? theme.surface : theme.textPrimary).color)
        .frame(minWidth: 86, minHeight: isSelected ? 58 : 48)
        .padding(.horizontal, DesignTokens.Spacing.sm)
        .background {
            RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                .fill((isSelected ? theme.primary : theme.surface).color)
        }
        .overlay {
            RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                .stroke(theme.border.color.opacity(isSelected ? 0.35 : 0.7), lineWidth: 1)
        }
        .shadow(
            color: DesignTokens.Shadows.paper.color.color,
            radius: isSelected ? DesignTokens.Shadows.paper.radius : 6,
            x: 0,
            y: isSelected ? DesignTokens.Shadows.paper.y : 3
        )
    }
}
