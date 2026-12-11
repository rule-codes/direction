public import Pair

extension Direction {

    @frozen public enum Chirality: Sendable, Hashable, CaseIterable {

        case left

        case right
    }
}

extension Direction.Chirality {

    @inlinable
    public static func opposite(of chirality: Self) -> Self {
        switch chirality {
        case .left: return .right
        case .right: return .left
        }
    }
}

extension Direction.Chirality {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }

    @inlinable
    public static prefix func ! (value: Self) -> Self {
        Self.opposite(of: value)
    }

    @inlinable
    public var mirrored: Self { opposite }
}

extension Direction.Chirality {

    public static var standard: Self { .right }

    // swift-linter:disable:next compound identifier
    // REASON: `directX` names the handedness convention of Microsoft DirectX (Direct3D), a product name, not two words.
    public static var directX: Self { .left }
}

#if !hasFeature(Embedded)
    extension Direction.Chirality: Swift::Codable {}
#endif

extension Direction.Chirality {

    public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Direction.Chirality, Payload>
}

@available(*, deprecated, renamed: "Direction.Chirality")
public typealias Chirality = Direction.Chirality
