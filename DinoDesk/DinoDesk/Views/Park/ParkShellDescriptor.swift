import Foundation

public struct ParkShellDescriptor: Equatable, Sendable {
    public let tab: ParkTab
    public let title: String
    public let systemImageName: String

    public static func descriptor(for tab: ParkTab) -> ParkShellDescriptor {
        switch tab {
        case .today:
            ParkShellDescriptor(tab: tab, title: "今日", systemImageName: "leaf.fill")
        case .collection:
            ParkShellDescriptor(tab: tab, title: "收藏", systemImageName: "pawprint.fill")
        case .hatch:
            ParkShellDescriptor(tab: tab, title: "孵化", systemImageName: "oval.fill")
        case .settings:
            ParkShellDescriptor(tab: tab, title: "设置", systemImageName: "gearshape.fill")
        }
    }
}
