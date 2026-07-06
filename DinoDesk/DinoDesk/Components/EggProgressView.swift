import SwiftUI

public struct EggProgressDescriptor: Equatable, Sendable {
    public let title: String
    public let progress: Double?
    public let helperText: String?

    public init(title: String, progress: Double?, helperText: String?) {
        self.title = title
        self.progress = progress
        self.helperText = helperText
    }

    public var clampedProgress: Double? {
        progress.map { min(max($0, 0), 1) }
    }
}

public struct EggProgressView: View {
    private let descriptor: EggProgressDescriptor
    private let theme: DinoDeskTheme

    public init(descriptor: EggProgressDescriptor, theme: DinoDeskTheme) {
        self.descriptor = descriptor
        self.theme = theme
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            Text(descriptor.title)
                .font(.system(size: DesignTokens.Typography.headingMedium, weight: .semibold))
                .foregroundStyle(theme.textPrimary.color)

            progressBar

            if let helperText = descriptor.helperText {
                Text(helperText)
                    .font(.system(size: DesignTokens.Typography.caption, weight: .regular))
                    .foregroundStyle(theme.textSecondary.color)
            }
        }
    }

    private var progressBar: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                    .fill(theme.elevatedSurface.color)
                RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                    .stroke(theme.border.color.opacity(0.45), lineWidth: 1)

                if let progress = descriptor.clampedProgress {
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                        .fill(theme.accent.color)
                        .frame(width: proxy.size.width * progress)
                }
            }
        }
        .frame(height: 10)
        .accessibilityLabel(descriptor.title)
        .accessibilityValue(accessibilityValue)
    }

    private var accessibilityValue: String {
        guard let progress = descriptor.clampedProgress else {
            return "暂无进度"
        }
        return "\(Int((progress * 100).rounded()))%"
    }
}
