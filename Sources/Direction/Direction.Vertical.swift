extension Direction {

    @frozen public enum Vertical: Sendable, Hashable, CaseIterable {

        case upward

        case downward
    }
}

extension Direction.Vertical {

    @inlinable
    public static func opposite(of orientation: Self) -> Self {
        switch orientation {
        case .upward: return .downward
        case .downward: return .upward
        }
    }
}

extension Direction.Vertical {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }
}

extension Direction.Vertical {

    @inlinable
    public var isUpward: Bool { self == .upward }

    @inlinable
    public var isDownward: Bool { self == .downward }
}

#if !hasFeature(Embedded)
    extension Direction.Vertical: Swift::Codable {}
#endif

extension Direction.Vertical: Swift::CustomStringConvertible {

    public var description: String {
        switch self {
        case .upward: return "upward"
        case .downward: return "downward"
        }
    }
}

@available(*, deprecated, renamed: "Direction.Vertical")
public typealias Vertical = Direction.Vertical
