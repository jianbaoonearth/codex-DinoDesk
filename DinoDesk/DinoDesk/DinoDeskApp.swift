import SwiftData
import SwiftUI

public struct DinoDeskApplication: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    private let modelContainer: ModelContainer

    public init() {
        do {
            modelContainer = try DinoDeskAppEnvironment.makeModelContainer()
        } catch {
            fatalError("Failed to start Dino Desk: \(error)")
        }
    }

    public var body: some Scene {
        WindowGroup("Dino Park") {
            ParkWindowView()
        }
        .modelContainer(modelContainer)
    }
}
