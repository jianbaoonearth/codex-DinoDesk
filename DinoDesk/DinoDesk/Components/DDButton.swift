import SwiftUI

public enum DDButtonVariant: CaseIterable, Sendable {
    case primary
    case secondary
    case destructive
}

public struct DDButtonDescriptor: Equatable, Sendable {
    public let variant: DDButtonVariant
    public let foreground: DDColorToken
    public let background: DDColorToken
    public let border: DDColorToken
    public let isEnabled: Bool
    public let opacity: Double

    public static func descriptor(
        for variant: DDButtonVariant,
        isEnabled: Bool,
        theme: DinoDeskTheme
    ) -> DDButtonDescriptor {
        let foreground: DDColorToken
        let background: DDColorToken

        switch variant {
        case .primary:
            foreground = theme.surface
            background = theme.primary
        case .secondary:
            foreground = theme.textPrimary
            background = theme.surface
        case .destructive:
            foreground = theme.surface
            background = DesignTokens.Colors.danger
        }

        return DDButtonDescriptor(
            variant: variant,
            foreground: foreground,
            background: background,
            border: theme.border,
            isEnabled: isEnabled,
            opacity: isEnabled ? 1 : 0.48
        )
    }
}

public struct DDButton: View {
    private let title: String
    private let systemImageName: String?
    private let descriptor: DDButtonDescriptor
    private let action: () -> Void

    public init(
        _ title: String,
        systemImageName: String? = nil,
        variant: DDButtonVariant,
        isEnabled: Bool = true,
        theme: DinoDeskTheme,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImageName = systemImageName
        self.descriptor = DDButtonDescriptor.descriptor(for: variant, isEnabled: isEnabled, theme: theme)
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: DesignTokens.Spacing.xs) {
                if let systemImageName {
                    Image(systemName: systemImageName)
                }
                Text(title)
            }
            .font(.system(size: DesignTokens.Typography.body, weight: .semibold))
            .foregroundStyle(descriptor.foreground.color)
            .padding(.horizontal, DesignTokens.Spacing.md)
            .frame(minHeight: 40)
            .background {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                    .fill(descriptor.background.color)
            }
            .overlay {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md, style: .continuous)
                    .stroke(descriptor.border.color.opacity(0.55), lineWidth: 1)
            }
            .opacity(descriptor.opacity)
        }
        .buttonStyle(.plain)
        .disabled(!descriptor.isEnabled)
    }
}
