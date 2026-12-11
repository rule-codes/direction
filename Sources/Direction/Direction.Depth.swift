extension Direction {

    @frozen public enum Depth: Sendable, Hashable, CaseIterable {

        case forward

        case backward
    }
}

extension Direction.Depth {

    @inlinable
    public static func opposite(of orientation: Self) -> Self {
        switch orientation {
        case .forward: return .backward
        case .backward: return .forward
        }
    }
}

extension Direction.Depth {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }
}

extension Direction.Depth {

    @inlinable
    public var isForward: Bool { self == .forward }

    @inlinable
    public var isBackward: Bool { self == .backward }
}

#if !hasFeature(Embedded)
    extension Direction.Depth: Swift::Codable {}
#endif

extension Direction.Depth: Swift::CustomStringConvertible {

    public var description: String {
        switch self {
        case .forward: return "forward"
        case .backward: return "backward"
        }
    }
}

@available(*, deprecated, renamed: "Direction.Depth")
public typealias Depth = Direction.Depth
