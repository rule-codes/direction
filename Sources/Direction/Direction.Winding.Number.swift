extension Direction.Winding {

    @frozen public struct Number: Hashable {

        public var turns: Int

        @inlinable
        public init<Source: BinaryInteger>(_ turns: Source) {
            self.turns = Int(turns)
        }
    }
}

extension Direction.Winding.Number {

    @inlinable
    public var winding: Direction.Winding? {
        turns == 0 ? nil : Direction.Winding(direction: Direction(sign: turns))
    }
}

extension Direction.Winding.Number: ExpressibleByIntegerLiteral {

    @inlinable
    public init(integerLiteral value: Int) {
        self.turns = value
    }
}

extension Direction.Winding.Number: AdditiveArithmetic {

    @inlinable
    public static var zero: Self { 0 }

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(lhs.turns + rhs.turns)
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        Self(lhs.turns - rhs.turns)
    }

    @inlinable
    public static prefix func - (value: Self) -> Self {
        Self(-value.turns)
    }
}

extension Direction.Winding.Number: Comparable {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.turns < rhs.turns
    }
}

#if !hasFeature(Embedded)
    extension Direction.Winding.Number: Swift::Codable {}
#endif
