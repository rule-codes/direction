public import Pair

extension Direction {

    public protocol Orientation: Sendable, Hashable, CaseIterable where AllCases == [Self] {

        var opposite: Self { get }

        var direction: Direction { get }

        init(direction: Direction)
    }
}

extension Direction.Orientation {

    @inlinable
    public static prefix func ! (value: Self) -> Self {
        value.opposite
    }

    @inlinable
    public static var allCases: [Self] {
        Direction.allCases.map { Self(direction: $0) }
    }
}

extension Direction.Orientation {

    @inlinable
    public init(_ condition: Bool) {
        self.init(direction: condition ? Direction.positive : Direction.negative)
    }

    @inlinable
    public var isPositive: Bool {
        direction == Direction.positive
    }

    @inlinable
    public var isNegative: Bool {
        direction == Direction.negative
    }
}

extension Direction {

    public typealias Oriented<
        O: Direction.Orientation,
        Scalar: ~Copyable & ~Escapable
    > = Pair<O, Scalar>
}

extension Direction.Orientation {

    public typealias Value<Scalar: ~Copyable & ~Escapable> = Direction.Oriented<Self, Scalar>
}

@available(*, deprecated, renamed: "Direction.Orientation")
public typealias Orientation = Direction.Orientation

@available(*, deprecated, renamed: "Direction.Oriented")
public typealias Oriented<
    O: Direction.Orientation,
    Scalar: ~Copyable & ~Escapable
> = Direction.Oriented<O, Scalar>
