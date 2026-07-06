import SwiftUI

public enum MealStatusCardState: CaseIterable, Equatable, Sendable {
    case notDue
    case pending
    case responded
    case finished
    case skipped
    case missed

    public var title: String {
        switch self {
        case .notDue:
            "未到时间"
        case .pending:
            "待响应"
        case .responded:
            "已响应"
        case .finished:
            "已吃完"
        case .skipped:
            "已跳过"
        case .missed:
            "晚了点"
        }
    }

    public func message(for mealTitle: String) -> String {
        switch self {
        case .notDue:
            "\(mealTitle)还没到。"
        case .pending:
            "差不多可以准备吃饭了。"
        case .responded:
            "已经出发去吃饭。"
        case .finished:
            "吃完了，继续慢慢来。"
        case .skipped:
            "今天这餐先跳过。"
        case .missed:
            "这餐晚了点，下次早点照顾自己。"
        }
    }

    func accentColor(in theme: DinoDeskTheme) -> DDColorToken {
        switch self {
        case .notDue, .skipped:
            theme.textSecondary
        case .pending:
            theme.accent
        case .responded, .finished:
            DesignTokens.Colors.success
        case .missed:
            DesignTokens.Colors.warning
        }
    }
}

public struct MealStatusCardDescriptor: Equatable, Sendable {
    public let title: String
    public let timeWindow: String
    public let state: MealStatusCardState
    public let message: String
    public let symbolName: String
    public let primaryActionTitle: String?

    public init(
        title: String,
        timeWindow: String,
        state: MealStatusCardState,
        symbolName: String,
        primaryActionTitle: String? = nil
    ) {
        self.title = title
        self.timeWindow = timeWindow
        self.state = state
        self.message = state.message(for: title)
        self.symbolName = symbolName
        self.primaryActionTitle = primaryActionTitle
    }
}

public struct MealStatusCardView: View {
    private let descriptor: MealStatusCardDescriptor
    private let theme: DinoDeskTheme

    public init(descriptor: MealStatusCardDescriptor, theme: DinoDeskTheme) {
        self.descriptor = descriptor
        self.theme = theme
    }

    public var body: some View {
        PaperCard(theme: theme) {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                HStack(alignment: .top, spacing: DesignTokens.Spacing.sm) {
                    Image(systemName: descriptor.symbolName)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(descriptor.state.accentColor(in: theme).color)

                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                        Text(descriptor.title)
                            .font(.system(size: DesignTokens.Typography.headingMedium, weight: .semibold))
                            .foregroundStyle(theme.textPrimary.color)
                        Text(descriptor.timeWindow)
                            .font(.system(size: DesignTokens.Typography.caption, weight: .medium))
                            .foregroundStyle(theme.textSecondary.color)
                    }

                    Spacer()

                    Text(descriptor.state.title)
                        .font(.system(size: DesignTokens.Typography.caption, weight: .semibold))
                        .foregroundStyle(descriptor.state.accentColor(in: theme).color)
                        .padding(.horizontal, DesignTokens.Spacing.sm)
                        .frame(minHeight: 24)
                        .background {
                            RoundedRectangle(cornerRadius: DesignTokens.Radius.sm, style: .continuous)
                                .fill(theme.elevatedSurface.color)
                        }
                }

                Text(descriptor.message)
                    .font(.system(size: DesignTokens.Typography.body, weight: .regular))
                    .foregroundStyle(theme.textPrimary.color)

                if let primaryActionTitle = descriptor.primaryActionTitle {
                    DDButton(
                        primaryActionTitle,
                        systemImageName: "checkmark",
                        variant: .primary,
                        isEnabled: false,
                        theme: theme
                    ) {}
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}
