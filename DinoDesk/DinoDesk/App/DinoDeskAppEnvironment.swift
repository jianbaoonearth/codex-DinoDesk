import SwiftData

public enum DinoDeskAppEnvironment {
    @MainActor
    public static func makeModelContainer(isStoredInMemoryOnly: Bool = false) throws -> ModelContainer {
        let container: ModelContainer
        if isStoredInMemoryOnly {
            let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
            container = try ModelContainer(for: DinoDeskSchema.schema, configurations: configuration)
        } else {
            container = try ModelContainer(for: DinoDeskSchema.schema)
        }

        try BootstrapService.bootstrapIfNeeded(in: container.mainContext)
        return container
    }
}
