extension Direction.Chirality: Direction.Orientation {

    @inlinable
    public var direction: Direction {
        switch self {
        case .right: return .positive
        case .left: return .negative
        }
    }

    @inlinable
    public init(direction: Direction) {
        switch direction {
        case .positive: self = .right
        case .negative: self = .left
        }
    }
}
