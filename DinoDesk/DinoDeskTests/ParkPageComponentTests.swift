import XCTest
@testable import DinoDesk

final class ParkPageComponentTests: XCTestCase {
    func testMealStatusCardStatesUseDesignCopyAndNoShellActions() {
        XCTAssertEqual(MealStatusCardState.notDue.message(for: "午饭"), "午饭还没到。")
        XCTAssertEqual(MealStatusCardState.notDue.message(for: "晚饭"), "晚饭还没到。")
        XCTAssertEqual(MealStatusCardState.pending.message(for: "午饭"), "差不多可以准备吃饭了。")
        XCTAssertEqual(MealStatusCardState.responded.message(for: "午饭"), "已经出发去吃饭。")
        XCTAssertEqual(MealStatusCardState.finished.message(for: "午饭"), "吃完了，继续慢慢来。")
        XCTAssertEqual(MealStatusCardState.skipped.message(for: "午饭"), "今天这餐先跳过。")
        XCTAssertEqual(MealStatusCardState.missed.message(for: "午饭"), "这餐晚了点，下次早点照顾自己。")

        let cards = ParkTodayShellDescriptor.defaultMealCards

        XCTAssertEqual(cards.map(\.title), ["午饭", "晚饭"])
        XCTAssertEqual(cards.map(\.timeWindow), ["12:00 - 13:30", "18:00 - 20:00"])
        XCTAssertEqual(cards.map(\.state), [.notDue, .notDue])
        XCTAssertEqual(cards.map(\.message), ["午饭还没到。", "晚饭还没到。"])
        XCTAssertTrue(cards.allSatisfy { $0.primaryActionTitle == nil })
    }

    func testDinoCardDescriptorsUseCatalogWithoutInventingOwnership() {
        let cards = ParkCollectionShellDescriptor.cards(from: SpeciesCatalog.definitions)

        XCTAssertEqual(cards.count, 10)
        XCTAssertEqual(cards.map(\.speciesID), SpeciesCatalog.definitions.map(\.id))
        XCTAssertEqual(cards.first?.name, "三角龙")
        XCTAssertEqual(cards.first?.rarity, .common)
        XCTAssertTrue(cards.allSatisfy { $0.ownedCount == nil })
        XCTAssertTrue(cards.allSatisfy { $0.isOnDesk == nil })
        XCTAssertTrue(cards.allSatisfy { $0.ownershipText == "收藏待读取" })
        XCTAssertTrue(cards.allSatisfy { $0.deskStateText == "上桌状态待读取" })
    }

    func testHatchPanelDescriptorShowsDisabledShellAndSpecProbabilities() {
        let descriptor = ParkHatchShellDescriptor.empty

        XCTAssertEqual(descriptor.title, "恐龙蛋")
        XCTAssertNil(descriptor.eggCount)
        XCTAssertEqual(descriptor.eggCountText, "蛋数待读取")
        XCTAssertFalse(descriptor.canHatch)
        XCTAssertNil(descriptor.progress.clampedProgress)
        XCTAssertEqual(descriptor.buttonTitle, "孵化")
        XCTAssertEqual(descriptor.fragmentText, "碎片待读取")
        XCTAssertEqual(descriptor.probabilities.map(\.title), ["普通", "稀有", "超稀有"])
        XCTAssertEqual(descriptor.probabilities.map(\.valueText), ["75%", "24%", "1%"])
    }
}
