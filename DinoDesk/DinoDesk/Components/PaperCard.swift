import SwiftUI

public struct PaperCard<Content: View>: View {
    private let theme: DinoDeskTheme
    private let content: Content

    public init(theme: DinoDeskTheme, @ViewBuilder content: () -> Content) {
        self.theme = theme
        self.content = content()
    }

    public var body: some View {
        content
            .padding(DesignTokens.Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                    .fill(theme.surface.color)
            }
            .overlay {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                    .stroke(theme.border.color.opacity(0.55), lineWidth: 1)
            }
    }
}
