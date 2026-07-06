import SwiftUI
import XCTest
@testable import DinoDesk

final class ParkPhase2ShellTests: XCTestCase {
    func testParkTabsMatchRequiredPhase2Order() {
        XCTAssertEqual(ParkTab.allCases, [.today, .collection, .hatch, .settings])
        XCTAssertEqual(ParkTab.allCases.map(\.title), ["今日", "收藏", "孵化", "设置"])
        XCTAssertEqual(ParkTab.allCases.map(\.systemImageName), [
            "leaf.fill",
            "pawprint.fill",
            "oval.fill",
            "gearshape.fill"
        ])
    }

    func testDesignTokensExposeLockedV2Foundation() {
        XCTAssertEqual(DesignTokens.Colors.parkBackground.hex, 0xFFF7E8)
        XCTAssertEqual(DesignTokens.Colors.paperSurface.hex, 0xFFFDF6)
        XCTAssertEqual(DesignTokens.Colors.primaryMoss.hex, 0x5F7F2F)
        XCTAssertEqual(DesignTokens.Colors.accentAmber.hex, 0xD9A62E)
        XCTAssertEqual(DesignTokens.Colors.textPrimary.hex, 0x332D22)
        XCTAssertEqual(DesignTokens.Colors.darkParkBackground.hex, 0x202419)

        XCTAssertEqual(DesignTokens.Spacing.xs, 6)
        XCTAssertEqual(DesignTokens.Spacing.sm, 10)
        XCTAssertEqual(DesignTokens.Spacing.md, 16)
        XCTAssertEqual(DesignTokens.Spacing.lg, 24)
        XCTAssertEqual(DesignTokens.Spacing.xl, 32)

        XCTAssertEqual(DesignTokens.Radius.sm, 8)
        XCTAssertEqual(DesignTokens.Radius.md, 14)
        XCTAssertEqual(DesignTokens.Radius.lg, 22)
    }

    func testThemeFollowsSystemLightAndDarkSchemes() {
        XCTAssertEqual(DinoDeskTheme.current(for: .light), .light)
        XCTAssertEqual(DinoDeskTheme.current(for: .dark), .dark)
        XCTAssertEqual(DinoDeskTheme.light.background.hex, DesignTokens.Colors.parkBackground.hex)
        XCTAssertEqual(DinoDeskTheme.dark.background.hex, DesignTokens.Colors.darkParkBackground.hex)
    }

    @MainActor
    func testTopTabsSelectionActionUpdatesSelectedTabBinding() {
        let selectedTab = SelectionBox(.today)
        let binding = Binding<ParkTab>(
            get: { selectedTab.value },
            set: { selectedTab.value = $0 }
        )

        DDTopTabs.select(.settings, selection: binding)

        XCTAssertEqual(selectedTab.value, .settings)
    }

    func testParkShellDescriptorsCoverEveryReachableTab() {
        let descriptors = ParkTab.allCases.map(ParkShellDescriptor.descriptor(for:))

        XCTAssertEqual(descriptors.map(\.tab), ParkTab.allCases)
        XCTAssertEqual(descriptors.map(\.title), ["今日", "收藏", "孵化", "设置"])
        XCTAssertEqual(descriptors.map(\.systemImageName), ParkTab.allCases.map(\.systemImageName))
    }
}

private final class SelectionBox: @unchecked Sendable {
    var value: ParkTab

    init(_ value: ParkTab) {
        self.value = value
    }
}
