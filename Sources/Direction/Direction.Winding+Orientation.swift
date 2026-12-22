extension Direction.Winding: Direction.Orientation {

    @inlinable
    public var direction: Direction {
        switch self {
        case .counterclockwise: return .positive
        case .clockwise: return .negative
        }
    }

    @inlinable
    public init(direction: Direction) {
        switch direction {
        case .positive: self = .counterclockwise
        case .negative: self = .clockwise
        }
    }
}
