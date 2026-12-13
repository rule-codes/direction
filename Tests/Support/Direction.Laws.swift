public import Direction

extension Direction {

    @frozen
    public enum Laws {}
}

extension Direction.Laws {

    @inlinable
    public static func involution<O: Direction.Orientation>(_ value: O) -> Bool {
        value.opposite.opposite == value && !(!value) == value
    }

    @inlinable
    public static func reconstruction<O: Direction.Orientation>(_ value: O) -> Bool {
        O(direction: value.direction) == value
    }

    @inlinable
    public static func opposition<O: Direction.Orientation>(_ value: O) -> Bool {
        value.opposite.direction == Direction.opposite(of: value.direction)
    }

    @inlinable
    public static func cases<O: Direction.Orientation>(_: O.Type) -> Bool {
        O.allCases.count == 2
            && O.allCases[0].direction == Direction.positive
            && O.allCases[1].direction == Direction.negative
    }
}
