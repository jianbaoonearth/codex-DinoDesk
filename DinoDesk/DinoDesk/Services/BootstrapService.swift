import SwiftData

public struct BootstrapReport: Equatable, Sendable {
    public let speciesCount: Int
    public let settingsCount: Int
    public let eggRewardStateCount: Int
    public let fragmentWalletCount: Int
}

public enum BootstrapService {
    public static func bootstrapIfNeeded(in context: ModelContext) throws {
        if try context.fetch(FetchDescriptor<UserSettings>()).isEmpty {
            context.insert(UserSettings())
        }

        let existingSpeciesIds = Set(try context.fetch(FetchDescriptor<DinosaurSpecies>()).map(\.id))
        for definition in SpeciesCatalog.definitions where !existingSpeciesIds.contains(definition.id) {
            context.insert(definition.makeModel())
        }

        if try context.fetch(FetchDescriptor<EggRewardState>()).isEmpty {
            context.insert(EggRewardState())
        }

        if try context.fetch(FetchDescriptor<FragmentWallet>()).isEmpty {
            context.insert(FragmentWallet())
        }

        try context.save()
    }

    public static func makeBootstrapReport(in context: ModelContext) -> BootstrapReport {
        BootstrapReport(
            speciesCount: count(DinosaurSpecies.self, in: context),
            settingsCount: count(UserSettings.self, in: context),
            eggRewardStateCount: count(EggRewardState.self, in: context),
            fragmentWalletCount: count(FragmentWallet.self, in: context)
        )
    }

    private static func count<T: PersistentModel>(_ modelType: T.Type, in context: ModelContext) -> Int {
        (try? context.fetchCount(FetchDescriptor<T>())) ?? 0
    }
}
