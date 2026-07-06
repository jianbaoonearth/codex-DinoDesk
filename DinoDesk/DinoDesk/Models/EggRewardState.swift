import Foundation
import SwiftData

@Model
public final class EggRewardState {
    public var id: UUID
    public var eggCount: Int
    public var consecutiveUseDays: Int
    public var onTimeMealConfirmationsInCycle: Int
    public var lastRewardDate: Date?

    public init(
        id: UUID = UUID(),
        eggCount: Int = 0,
        consecutiveUseDays: Int = 0,
        onTimeMealConfirmationsInCycle: Int = 0,
        lastRewardDate: Date? = nil
    ) {
        self.id = id
        self.eggCount = eggCount
        self.consecutiveUseDays = consecutiveUseDays
        self.onTimeMealConfirmationsInCycle = onTimeMealConfirmationsInCycle
        self.lastRewardDate = lastRewardDate
    }
}
