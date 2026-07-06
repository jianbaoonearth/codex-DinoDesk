import SwiftData

@Model
public final class DinosaurSpecies {
    @Attribute(.unique) public var id: String
    public var name: String
    public var rarityRawValue: String
    public var era: String
    public var diet: String
    public var bodySizeLevel: Int
    public var realFeature: String
    public var personality: String
    public var cardText: String

    public var rarity: DinosaurRarity {
        DinosaurRarity(rawValue: rarityRawValue) ?? .common
    }

    public init(
        id: String,
        name: String,
        rarity: DinosaurRarity,
        era: String,
        diet: String,
        bodySizeLevel: Int,
        realFeature: String,
        personality: String,
        cardText: String
    ) {
        self.id = id
        self.name = name
        self.rarityRawValue = rarity.rawValue
        self.era = era
        self.diet = diet
        self.bodySizeLevel = bodySizeLevel
        self.realFeature = realFeature
        self.personality = personality
        self.cardText = cardText
    }
}
