import DinoDesk
import Foundation

let container = try DinoDeskAppEnvironment.makeModelContainer(isStoredInMemoryOnly: true)

let report = BootstrapService.makeBootstrapReport(in: container.mainContext)
print("DinoDeskSmoke species=\(report.speciesCount) settings=\(report.settingsCount) eggStates=\(report.eggRewardStateCount)")
