public enum ParkTodayShellDescriptor {
    public static let defaultMealCards: [MealStatusCardDescriptor] = [
        MealStatusCardDescriptor(
            title: "午饭",
            timeWindow: "12:00 - 13:30",
            state: .notDue,
            symbolName: "sun.max.fill"
        ),
        MealStatusCardDescriptor(
            title: "晚饭",
            timeWindow: "18:00 - 20:00",
            state: .notDue,
            symbolName: "moon.stars.fill"
        )
    ]

    public static let eggProgress = EggProgressDescriptor(
        title: "下一枚蛋",
        progress: nil,
        helperText: "继续按时吃饭后会出现进度"
    )
}

public enum ParkCollectionShellDescriptor {
    public static func cards(
        from species: [DinosaurSpeciesDefinition]
    ) -> [DinoCardDescriptor] {
        species.map { DinoCardDescriptor(species: $0) }
    }
}

public enum ParkHatchShellDescriptor {
    public static let empty = HatchEggPanelDescriptor(
        title: "恐龙蛋",
        eggCount: nil,
        progress: EggProgressDescriptor(
            title: "下一枚蛋",
            progress: nil,
            helperText: "继续按时吃饭后会出现进度"
        ),
        buttonTitle: "孵化",
        fragmentText: "碎片待读取",
        probabilities: [
            HatchProbabilityDescriptor(rarity: .common, title: "普通", valueText: "75%"),
            HatchProbabilityDescriptor(rarity: .rare, title: "稀有", valueText: "24%"),
            HatchProbabilityDescriptor(rarity: .ultraRare, title: "超稀有", valueText: "1%")
        ]
    )
}
