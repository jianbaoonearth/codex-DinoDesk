import SwiftData
import XCTest
@testable import DinoDesk

@MainActor
final class BootstrapServiceTests: XCTestCase {
    func testSpeciesCatalogIncludesRequiredDinosaursAndValidCardText() {
        let definitions = SpeciesCatalog.definitions

        XCTAssertEqual(definitions.count, 10)
        XCTAssertEqual(
            Set(definitions.map(\.id)),
            [
                "triceratops",
                "stegosaurus",
                "parasaurolophus",
                "ankylosaurus",
                "velociraptor",
                "brachiosaurus",
                "dreadnoughtus",
                "oviraptor",
                "tyrannosaurus",
                "therizinosaurus"
            ]
        )
        XCTAssertEqual(definitions.filter { $0.rarity == .common }.count, 5)
        XCTAssertEqual(definitions.filter { $0.rarity == .rare }.count, 3)
        XCTAssertEqual(definitions.filter { $0.rarity == .ultraRare }.count, 2)

        for definition in definitions {
            XCTAssert(
                (80...150).contains(definition.cardText.count),
                "\(definition.name) card text should be 80-150 characters"
            )
        }
    }

    func testBootstrapCreatesDefaultDataOnce() throws {
        let container = try makeInMemoryContainer()
        let context = container.mainContext

        try BootstrapService.bootstrapIfNeeded(in: context)
        try BootstrapService.bootstrapIfNeeded(in: context)

        let settings = try context.fetch(FetchDescriptor<UserSettings>())
        let species = try context.fetch(FetchDescriptor<DinosaurSpecies>())
        let eggStates = try context.fetch(FetchDescriptor<EggRewardState>())
        let wallets = try context.fetch(FetchDescriptor<FragmentWallet>())

        XCTAssertEqual(settings.count, 1)
        XCTAssertEqual(species.count, 10)
        XCTAssertEqual(eggStates.count, 1)
        XCTAssertEqual(wallets.count, 1)

        let userSettings = try XCTUnwrap(settings.first)
        XCTAssertEqual(userSettings.lunchStartMinute, 12 * 60)
        XCTAssertEqual(userSettings.lunchEndMinute, 13 * 60 + 30)
        XCTAssertEqual(userSettings.dinnerStartMinute, 18 * 60)
        XCTAssertEqual(userSettings.dinnerEndMinute, 20 * 60)
        XCTAssertTrue(userSettings.soundEnabled)
        XCTAssertFalse(userSettings.notificationFallbackEnabled)
        XCTAssertTrue(userSettings.randomVisitorEnabled)
        XCTAssertFalse(userSettings.launchAtLoginEnabled)

        let report = BootstrapService.makeBootstrapReport(in: context)
        XCTAssertEqual(report.speciesCount, 10)
        XCTAssertEqual(report.settingsCount, 1)
        XCTAssertEqual(report.eggRewardStateCount, 1)
        XCTAssertEqual(report.fragmentWalletCount, 1)
    }

    private func makeInMemoryContainer() throws -> ModelContainer {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(for: DinoDeskSchema.schema, configurations: configuration)
    }
}
