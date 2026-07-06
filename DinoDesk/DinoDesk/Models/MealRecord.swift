import Foundation
import SwiftData

@Model
public final class MealRecord {
    public var id: UUID
    public var date: Date
    public var mealTypeRawValue: String
    public var windowStartMinute: Int
    public var windowEndMinute: Int
    public var statusRawValue: String
    public var respondedAt: Date?
    public var finishedAt: Date?

    public var mealType: MealType {
        MealType(rawValue: mealTypeRawValue) ?? .lunch
    }

    public var status: MealRecordStatus {
        MealRecordStatus(rawValue: statusRawValue) ?? .pending
    }

    public init(
        id: UUID = UUID(),
        date: Date,
        mealType: MealType,
        windowStartMinute: Int,
        windowEndMinute: Int,
        status: MealRecordStatus = .pending,
        respondedAt: Date? = nil,
        finishedAt: Date? = nil
    ) {
        self.id = id
        self.date = date
        self.mealTypeRawValue = mealType.rawValue
        self.windowStartMinute = windowStartMinute
        self.windowEndMinute = windowEndMinute
        self.statusRawValue = status.rawValue
        self.respondedAt = respondedAt
        self.finishedAt = finishedAt
    }
}
