extension Direction {

    @frozen public enum Horizontal: Sendable, Hashable, CaseIterable {

        case rightward

        case leftward
    }
}

extension Direction.Horizontal {

    @inlinable
    public static func opposite(of orientation: Self) -> Self {
        switch orientation {
        case .rightward: return .leftward
        case .leftward: return .rightward
        }
    }
}

extension Direction.Horizontal {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }
}

extension Direction.Horizontal {

    @inlinable
    public var isRightward: Bool { self == .rightward }

    @inlinable
    public var isLeftward: Bool { self == .leftward }
}

#if !hasFeature(Embedded)
    extension Direction.Horizontal: Swift::Codable {}
#endif

extension Direction.Horizontal: Swift::CustomStringConvertible {

    public var description: String {
        switch self {
        case .rightward: return "rightward"
        case .leftward: return "leftward"
        }
    }
}

@available(*, deprecated, renamed: "Direction.Horizontal")
public typealias Horizontal = Direction.Horizontal
