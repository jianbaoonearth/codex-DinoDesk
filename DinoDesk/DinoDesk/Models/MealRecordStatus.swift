public enum MealRecordStatus: String, Codable, CaseIterable, Sendable {
    case pending
    case responded
    case finished
    case snoozed
    case skipped
    case missed
}
