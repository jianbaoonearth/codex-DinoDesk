import Foundation
import SwiftData

@Model
public final class ReminderSchedule {
    public var id: UUID
    public var mealTypeRawValue: String
    public var stageRawValue: String
    public var scheduledAt: Date
    public var firedAt: Date?
    public var actionTakenRawValue: String?

    public var mealType: MealType {
        MealType(rawValue: mealTypeRawValue) ?? .lunch
    }

    public var stage: ReminderStage {
        ReminderStage(rawValue: stageRawValue) ?? .start
    }

    public var actionTaken: MealRecordStatus? {
        guard let actionTakenRawValue else { return nil }
        return MealRecordStatus(rawValue: actionTakenRawValue)
    }

    public init(
        id: UUID = UUID(),
        mealType: MealType,
        stage: ReminderStage,
        scheduledAt: Date,
        firedAt: Date? = nil,
        actionTaken: MealRecordStatus? = nil
    ) {
        self.id = id
        self.mealTypeRawValue = mealType.rawValue
        self.stageRawValue = stage.rawValue
        self.scheduledAt = scheduledAt
        self.firedAt = firedAt
        self.actionTakenRawValue = actionTaken?.rawValue
    }
}
