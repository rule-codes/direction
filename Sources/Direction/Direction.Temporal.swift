extension Direction {

    @frozen public enum Temporal: Sendable, Hashable, CaseIterable {

        case future

        case past
    }
}

extension Direction.Temporal {

    @inlinable
    public static func opposite(of orientation: Self) -> Self {
        switch orientation {
        case .future: return .past
        case .past: return .future
        }
    }
}

extension Direction.Temporal {

    @inlinable
    public var opposite: Self {
        Self.opposite(of: self)
    }
}

extension Direction.Temporal {

    @inlinable
    public var isFuture: Bool { self == .future }

    @inlinable
    public var isPast: Bool { self == .past }
}

#if !hasFeature(Embedded)
    extension Direction.Temporal: Swift::Codable {}
#endif

extension Direction.Temporal: Swift::CustomStringConvertible {

    public var description: String {
        switch self {
        case .future: return "future"
        case .past: return "past"
        }
    }
}

@available(*, deprecated, renamed: "Direction.Temporal")
public typealias Temporal = Direction.Temporal
