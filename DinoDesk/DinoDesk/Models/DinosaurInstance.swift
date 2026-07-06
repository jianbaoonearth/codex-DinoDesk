import Foundation
import SwiftData

@Model
public final class DinosaurInstance {
    public var id: UUID
    public var speciesId: String
    public var colorVariant: String
    public var acquiredAt: Date
    public var isActiveOnDesktop: Bool
    public var isMain: Bool

    public init(
        id: UUID = UUID(),
        speciesId: String,
        colorVariant: String = "default",
        acquiredAt: Date = Date(),
        isActiveOnDesktop: Bool = false,
        isMain: Bool = false
    ) {
        self.id = id
        self.speciesId = speciesId
        self.colorVariant = colorVariant
        self.acquiredAt = acquiredAt
        self.isActiveOnDesktop = isActiveOnDesktop
        self.isMain = isMain
    }
}
