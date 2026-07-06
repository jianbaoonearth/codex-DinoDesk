import SwiftUI

public struct SettingRowDescriptor: Equatable, Sendable {
    public let title: String
    public let value: String
    public let helperText: String?
    public let symbolName: String
    public let isEnabled: Bool

    public init(
        title: String,
        value: String,
        helperText: String?,
        symbolName: String,
        isEnabled: Bool
    ) {
        self.title = title
        self.value = value
        self.helperText = helperText
        self.symbolName = symbolName
        self.isEnabled = isEnabled
    }
}

public struct SettingRowView: View {
    private let descriptor: SettingRowDescriptor
    private let theme: DinoDeskTheme

    public init(descriptor: SettingRowDescriptor, theme: DinoDeskTheme) {
        self.descriptor = descriptor
        self.theme = theme
    }

    public var body: some View {
        HStack(alignment: .top, spacing: DesignTokens.Spacing.md) {
            Image(systemName: descriptor.symbolName)
                .font(.system(size: 16, weight: .semibold))
                .frame(width: 24)
                .foregroundStyle(theme.primary.color)

            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                HStack(spacing: DesignTokens.Spacing.sm) {
                    Text(descriptor.title)
                        .foregroundStyle(theme.textPrimary.color)
                    Spacer()
                    Text(descriptor.value)
                        .foregroundStyle(theme.textSecondary.color)
                }
                .font(.system(size: DesignTokens.Typography.body, weight: .medium))

                if let helperText = descriptor.helperText {
                    Text(helperText)
                        .font(.system(size: DesignTokens.Typography.caption, weight: .regular))
                        .foregroundStyle(theme.textSecondary.color)
                }
            }
        }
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
        .opacity(descriptor.isEnabled ? 1 : 0.48)
    }
}
