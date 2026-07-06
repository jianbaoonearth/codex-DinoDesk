import Foundation
import SwiftData

@Model
public final class UserSettings {
    public var id: UUID
    public var lunchStartMinute: Int
    public var lunchEndMinute: Int
    public var dinnerStartMinute: Int
    public var dinnerEndMinute: Int
    public var soundEnabled: Bool
    public var notificationFallbackEnabled: Bool
    public var randomVisitorEnabled: Bool
    public var launchAtLoginEnabled: Bool
    public var createdAt: Date
    public var updatedAt: Date

    public init(
        id: UUID = UUID(),
        lunchStartMinute: Int = 12 * 60,
        lunchEndMinute: Int = 13 * 60 + 30,
        dinnerStartMinute: Int = 18 * 60,
        dinnerEndMinute: Int = 20 * 60,
        soundEnabled: Bool = true,
        notificationFallbackEnabled: Bool = false,
        randomVisitorEnabled: Bool = true,
        launchAtLoginEnabled: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.lunchStartMinute = lunchStartMinute
        self.lunchEndMinute = lunchEndMinute
        self.dinnerStartMinute = dinnerStartMinute
        self.dinnerEndMinute = dinnerEndMinute
        self.soundEnabled = soundEnabled
        self.notificationFallbackEnabled = notificationFallbackEnabled
        self.randomVisitorEnabled = randomVisitorEnabled
        self.launchAtLoginEnabled = launchAtLoginEnabled
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
