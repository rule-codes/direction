public import Pair

extension Direction {

    @frozen public enum Chirality: Sendable, Hashable, CaseIterable {

        case right

        case left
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
    public var mirrored: Self { opposite }
}

extension Direction.Chirality {

    public static var standard: Self { .right }

    public static var directX: Self { .left }
}

#if !hasFeature(Embedded)
    extension Direction.Chirality: Swift::Codable {}
#endif

extension Direction.Chirality {

    public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Direction.Chirality, Payload>
}
