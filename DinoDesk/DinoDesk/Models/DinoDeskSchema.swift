import SwiftData

public enum DinoDeskSchema {
    public static let models: [any PersistentModel.Type] = [
        UserSettings.self,
        DinosaurSpecies.self,
        DinosaurInstance.self,
        MealRecord.self,
        EggRewardState.self,
        FragmentWallet.self,
        ReminderSchedule.self
    ]

    public static var schema: Schema {
        Schema(models)
    }
}
