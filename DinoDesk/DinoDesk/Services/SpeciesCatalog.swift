public struct DinosaurSpeciesDefinition: Equatable, Sendable {
    public let id: String
    public let name: String
    public let rarity: DinosaurRarity
    public let era: String
    public let diet: String
    public let bodySizeLevel: Int
    public let realFeature: String
    public let personality: String
    public let cardText: String

    public func makeModel() -> DinosaurSpecies {
        DinosaurSpecies(
            id: id,
            name: name,
            rarity: rarity,
            era: era,
            diet: diet,
            bodySizeLevel: bodySizeLevel,
            realFeature: realFeature,
            personality: personality,
            cardText: cardText
        )
    }
}

public enum SpeciesCatalog {
    public static let definitions: [DinosaurSpeciesDefinition] = [
        DinosaurSpeciesDefinition(
            id: "triceratops",
            name: "三角龙",
            rarity: .common,
            era: "Late Cretaceous",
            diet: "Herbivore",
            bodySizeLevel: 3,
            realFeature: "Three facial horns and a broad frill",
            personality: "温柔可靠的守护型",
            cardText: "三角龙有三根醒目的角和一圈宽宽的头盾，看起来很能挡事。Dino Desk 里的它像稳重的小保安，平时慢慢巡逻，饭点会认真提醒你先去吃点东西，还会摆出我帮你看着桌面的可靠表情。"
        ),
        DinosaurSpeciesDefinition(
            id: "stegosaurus",
            name: "剑龙",
            rarity: .common,
            era: "Late Jurassic",
            diet: "Herbivore",
            bodySizeLevel: 3,
            realFeature: "Tall back plates and tail spikes",
            personality: "慢半拍的治愈型",
            cardText: "剑龙背上有一排高高的骨板，尾巴还有尖刺，但它的节奏总是慢悠悠。它不催你，只会把饭点像小牌子一样举到眼前，让你想起该照顾自己了。它适合放在角落，安静得像一块会呼吸的小石头。"
        ),
        DinosaurSpeciesDefinition(
            id: "parasaurolophus",
            name: "副栉龙",
            rarity: .common,
            era: "Late Cretaceous",
            diet: "Herbivore",
            bodySizeLevel: 3,
            realFeature: "Long backward crest",
            personality: "爱哼哼的提醒型",
            cardText: "副栉龙头后有长长的管状头冠，常被想象成能发出低沉回声。它在桌面上喜欢轻轻哼两声，用不刺耳的小节奏提醒你饭点到了。它的提醒像短短的口哨，轻快，但不会打断你正在写的那一句。"
        ),
        DinosaurSpeciesDefinition(
            id: "ankylosaurus",
            name: "甲龙",
            rarity: .common,
            era: "Late Cretaceous",
            diet: "Herbivore",
            bodySizeLevel: 3,
            realFeature: "Armored body and tail club",
            personality: "粗犷但可靠的硬汉型",
            cardText: "甲龙身上覆盖厚厚骨甲，尾巴末端像一只小锤子。它看起来硬邦邦，却很会照顾同伴；当你硬扛工作时，它会用笨拙但可靠的姿态提醒你别逞强。它不讲漂亮话，只把饭点稳稳挡在你面前。"
        ),
        DinosaurSpeciesDefinition(
            id: "velociraptor",
            name: "迅猛龙",
            rarity: .common,
            era: "Late Cretaceous",
            diet: "Carnivore",
            bodySizeLevel: 1,
            realFeature: "Light body and sickle claw",
            personality: "坏坏的俏皮型",
            cardText: "迅猛龙体型轻巧，脚上有弯弯的镰刀爪，反应很快。Dino Desk 里的它不凶，只是有点坏笑；你拖延吃饭时，它会像发现战利品一样凑过来。它适合提醒那些嘴上说马上、手上还在继续的人。"
        ),
        DinosaurSpeciesDefinition(
            id: "brachiosaurus",
            name: "腕龙",
            rarity: .rare,
            era: "Late Jurassic",
            diet: "Herbivore",
            bodySizeLevel: 5,
            realFeature: "Very long neck and tall front legs",
            personality: "温柔巨大可靠型",
            cardText: "腕龙有长长的脖子和高高的前肢，像能看见很远的树梢。它在桌面上显得巨大却温柔，常低下头陪你待一会儿，再提醒你忙久了也要吃饭。它的存在感很稳，像一片慢慢靠近的树荫。"
        ),
        DinosaurSpeciesDefinition(
            id: "dreadnoughtus",
            name: "无畏龙",
            rarity: .rare,
            era: "Late Cretaceous",
            diet: "Herbivore",
            bodySizeLevel: 5,
            realFeature: "Massive titanosaur body",
            personality: "话糙理不糙人生导师型",
            cardText: "无畏龙名字听起来很有气势，身体也属于巨型蜥脚类。它像桌面上的大块头导师，话不绕弯：创意很重要，身体也重要，先把饭吃了再继续硬拼。它不会卖萌，只负责把道理讲到你没法装没听见。"
        ),
        DinosaurSpeciesDefinition(
            id: "oviraptor",
            name: "窃蛋龙",
            rarity: .rare,
            era: "Late Cretaceous",
            diet: "Omnivore",
            bodySizeLevel: 1,
            realFeature: "Beaked head and nesting behavior",
            personality: "狡黠守蛋专家型",
            cardText: "窃蛋龙名字有点冤，它其实常和筑巢、护蛋联系在一起。Dino Desk 里的它是守蛋小专家，孵化区归它盯着；饭点到了，它会催你把自己的事也照顾好。它的小聪明都用在守住节奏上，不让蛋和晚饭一起被忘掉。"
        ),
        DinosaurSpeciesDefinition(
            id: "tyrannosaurus",
            name: "霸王龙",
            rarity: .ultraRare,
            era: "Late Cretaceous",
            diet: "Carnivore",
            bodySizeLevel: 4,
            realFeature: "Large skull and tiny arms",
            personality: "毒舌但有温柔底色",
            cardText: "霸王龙有巨大的头骨、短短的前肢和极高识别度。它在桌面上自带气场，说话可能有点毒，但底色是关心：伟大的创作者，也不能靠空气活着。它提醒你吃饭时像在下命令，其实只是怕你又拖到很晚。"
        ),
        DinosaurSpeciesDefinition(
            id: "therizinosaurus",
            name: "镰刀龙",
            rarity: .ultraRare,
            era: "Late Cretaceous",
            diet: "Herbivore",
            bodySizeLevel: 3,
            realFeature: "Extremely long hand claws",
            personality: "怪脾气、优雅、锋利型",
            cardText: "镰刀龙最醒目的特征是长得夸张的手爪，优雅里带一点怪脾气。它不会大吵大闹，只会用锋利但克制的姿态提醒你：灵感要沉淀，胃也需要点实际的。它像一位挑剔的同桌，嫌弃你拖饭，但不会离开。"
        )
    ]
}
