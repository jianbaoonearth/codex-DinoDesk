public enum ReminderStage: String, Codable, CaseIterable, Sendable {
    case pre
    case start
    case overdue30
    case overdue60
}
