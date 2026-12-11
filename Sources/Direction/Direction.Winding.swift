public import Pair

extension Direction {

    @frozen public enum Winding: Sendable, Hashable, CaseIterable {

        case clockwise

        case counterclockwise
    }
}

extension Direction.Winding {

    @inlinable
    public static func opposite(of winding: Self) -> Self {
        switch winding {
        case .clockwise: return .counterclockwise
        case .counterclockwise: return .clockwise
        }
    }
}

extension Direction.Winding {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }

    @inlinable
    public static prefix func ! (value: Self) -> Self {
        Self.opposite(of: value)
    }
}

extension Direction.Winding {

    public static var cw: Self { .clockwise }

    public static var ccw: Self { .counterclockwise }
}

#if !hasFeature(Embedded)
    extension Direction.Winding: Swift::Codable {}
#endif

extension Direction.Winding {

    public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Direction.Winding, Payload>
}

@available(*, deprecated, renamed: "Direction.Winding")
public typealias Winding = Direction.Winding
