import XCTest
@testable import DinoDesk

final class ParkComponentFoundationTests: XCTestCase {
    func testButtonDescriptorsUseThemeTokensForEveryVariant() {
        let primary = DDButtonDescriptor.descriptor(for: .primary, isEnabled: true, theme: .light)
        let secondary = DDButtonDescriptor.descriptor(for: .secondary, isEnabled: true, theme: .light)
        let destructive = DDButtonDescriptor.descriptor(for: .destructive, isEnabled: true, theme: .light)
        let disabled = DDButtonDescriptor.descriptor(for: .primary, isEnabled: false, theme: .light)

        XCTAssertEqual(primary.background.hex, DesignTokens.Colors.primaryMoss.hex)
        XCTAssertEqual(primary.foreground.hex, DesignTokens.Colors.paperSurface.hex)
        XCTAssertEqual(secondary.background.hex, DesignTokens.Colors.paperSurface.hex)
        XCTAssertEqual(secondary.foreground.hex, DesignTokens.Colors.textPrimary.hex)
        XCTAssertEqual(destructive.background.hex, DesignTokens.Colors.danger.hex)
        XCTAssertFalse(disabled.isEnabled)
        XCTAssertEqual(disabled.opacity, 0.48)
    }

    func testRarityTagsUseQuietLabelsAndColors() {
        let common = RarityTagDescriptor.descriptor(for: .common, theme: .light)
        let rare = RarityTagDescriptor.descriptor(for: .rare, theme: .light)
        let ultraRare = RarityTagDescriptor.descriptor(for: .ultraRare, theme: .light)

        XCTAssertEqual(common.title, "普通")
        XCTAssertEqual(common.background.hex, DesignTokens.Colors.primaryMossMuted.hex)
        XCTAssertEqual(rare.title, "稀有")
        XCTAssertEqual(rare.background.hex, DesignTokens.Colors.softBlue.hex)
        XCTAssertEqual(ultraRare.title, "超稀有")
        XCTAssertEqual(ultraRare.background.hex, DesignTokens.Colors.accentAmber.hex)
    }

    func testDarkRarityTagsKeepReadableContrast() {
        for rarity in DinosaurRarity.allCases {
            let descriptor = RarityTagDescriptor.descriptor(for: rarity, theme: .dark)
            let contrast = contrastRatio(descriptor.foreground.hex, descriptor.background.hex)

            XCTAssertEqual(descriptor.backgroundOpacity, 1)
            XCTAssertGreaterThanOrEqual(contrast, 4.5, "\(descriptor.title) contrast should meet AA text contrast")
        }
    }

    func testEggProgressDescriptorClampsOnlyRealProgressValues() {
        let empty = EggProgressDescriptor(title: "下一枚蛋", progress: nil, helperText: "继续按时吃饭后会出现进度")
        let tooLow = EggProgressDescriptor(title: "下一枚蛋", progress: -0.4, helperText: nil)
        let tooHigh = EggProgressDescriptor(title: "下一枚蛋", progress: 1.4, helperText: nil)

        XCTAssertNil(empty.clampedProgress)
        XCTAssertEqual(tooLow.clampedProgress, 0)
        XCTAssertEqual(tooHigh.clampedProgress, 1)
    }

    func testSettingRowDescriptorPreservesLabelValueAndHelperText() {
        let descriptor = SettingRowDescriptor(
            title: "午饭时间",
            value: "12:00 - 13:30",
            helperText: "默认窗口",
            symbolName: "sun.max.fill",
            isEnabled: true
        )

        XCTAssertEqual(descriptor.title, "午饭时间")
        XCTAssertEqual(descriptor.value, "12:00 - 13:30")
        XCTAssertEqual(descriptor.helperText, "默认窗口")
        XCTAssertEqual(descriptor.symbolName, "sun.max.fill")
        XCTAssertTrue(descriptor.isEnabled)
    }

    func testSettingsShellRowsCoverRequiredP0Settings() {
        let rows = ParkSettingsShellDescriptor.defaultRows

        XCTAssertEqual(rows.map(\.title), [
            "午饭时间",
            "晚饭时间",
            "声音提醒",
            "系统通知兜底",
            "随机访客",
            "启动项"
        ])
        XCTAssertEqual(rows.map(\.value), [
            "12:00 - 13:30",
            "18:00 - 20:00",
            "开启",
            "关闭",
            "开启",
            "关闭"
        ])
    }
}

private func contrastRatio(_ firstHex: Int, _ secondHex: Int) -> Double {
    let first = relativeLuminance(firstHex)
    let second = relativeLuminance(secondHex)
    return (max(first, second) + 0.05) / (min(first, second) + 0.05)
}

private func relativeLuminance(_ hex: Int) -> Double {
    let red = linearColorComponent((hex >> 16) & 0xFF)
    let green = linearColorComponent((hex >> 8) & 0xFF)
    let blue = linearColorComponent(hex & 0xFF)
    return 0.2126 * red + 0.7152 * green + 0.0722 * blue
}

private func linearColorComponent(_ value: Int) -> Double {
    let normalized = Double(value) / 255
    if normalized <= 0.03928 {
        return normalized / 12.92
    }
    return pow((normalized + 0.055) / 1.055, 2.4)
}
