import Foundation
import SwiftData

@Model
public final class FragmentWallet {
    public var id: UUID
    public var fossilFragments: Int

    public init(id: UUID = UUID(), fossilFragments: Int = 0) {
        self.id = id
        self.fossilFragments = fossilFragments
    }
}
