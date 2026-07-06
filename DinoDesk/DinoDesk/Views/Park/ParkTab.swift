import Foundation

public enum ParkTab: String, CaseIterable, Identifiable, Sendable {
    case today
    case collection
    case hatch
    case settings

    public var id: String { rawValue }

    public var title: String {
        ParkShellDescriptor.descriptor(for: self).title
    }

    public var systemImageName: String {
        ParkShellDescriptor.descriptor(for: self).systemImageName
    }

    public var accessibilityLabel: String {
        "切换到\(title)"
    }
}
