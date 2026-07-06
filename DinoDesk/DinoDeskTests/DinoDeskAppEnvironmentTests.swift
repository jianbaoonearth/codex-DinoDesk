import XCTest
@testable import DinoDesk

@MainActor
final class DinoDeskAppEnvironmentTests: XCTestCase {
    func testMakeModelContainerBootstrapsDefaultAppData() throws {
        let container = try DinoDeskAppEnvironment.makeModelContainer(isStoredInMemoryOnly: true)
        let report = BootstrapService.makeBootstrapReport(in: container.mainContext)

        XCTAssertEqual(report.speciesCount, 10)
        XCTAssertEqual(report.settingsCount, 1)
        XCTAssertEqual(report.eggRewardStateCount, 1)
        XCTAssertEqual(report.fragmentWalletCount, 1)
    }
}
