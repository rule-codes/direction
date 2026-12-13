import Direction_Test_Support
import Testing

@testable import Direction

enum `Orientation Tests` {}

extension `Orientation Tests` {
    @Suite
    struct `Orientations preserve opposition and conversions through Direction` {

        @Test
        func `All orientation types conform to Orientation`() {
            func checkOrientation<T: Direction.Orientation>(_: T.Type) {
                #expect(T.allCases.count == 2)
            }

            checkOrientation(Direction.self)
            checkOrientation(Direction.Horizontal.self)
            checkOrientation(Direction.Vertical.self)
            checkOrientation(Direction.Depth.self)
            checkOrientation(Direction.Temporal.self)
        }

        @Test
        func `Opposite is an involution`() {
            func checkInvolution<T: Direction.Orientation>(_ value: T) {
                #expect(value.opposite.opposite == value)
                #expect(!(!value) == value)
            }

            checkInvolution(Direction.positive)
            checkInvolution(Direction.negative)
            checkInvolution(Direction.Horizontal.rightward)
            checkInvolution(Direction.Horizontal.leftward)
            checkInvolution(Direction.Vertical.upward)
            checkInvolution(Direction.Vertical.downward)
            checkInvolution(Direction.Depth.forward)
            checkInvolution(Direction.Depth.backward)
            checkInvolution(Direction.Temporal.future)
            checkInvolution(Direction.Temporal.past)
        }

        @Test
        func `All orientations are isomorphic to Direction`() {

            #expect(Direction.Horizontal(direction: .positive) == .rightward)
            #expect(Direction.Vertical(direction: .positive) == .upward)
            #expect(Direction.Depth(direction: .positive) == .forward)
            #expect(Direction.Temporal(direction: .positive) == .future)

            #expect(Direction.Horizontal(direction: .negative) == .leftward)
            #expect(Direction.Vertical(direction: .negative) == .downward)
            #expect(Direction.Depth(direction: .negative) == .backward)
            #expect(Direction.Temporal(direction: .negative) == .past)
        }

        @Test
        func `Direction property recovers the underlying direction`() {
            #expect(Direction.Horizontal.rightward.direction == .positive)
            #expect(Direction.Horizontal.leftward.direction == .negative)
            #expect(Direction.Vertical.upward.direction == .positive)
            #expect(Direction.Vertical.downward.direction == .negative)
            #expect(Direction.Depth.forward.direction == .positive)
            #expect(Direction.Depth.backward.direction == .negative)
            #expect(Direction.Temporal.future.direction == .positive)
            #expect(Direction.Temporal.past.direction == .negative)
        }

        @Test
        func `Round-trip through Direction preserves value`() {
            func checkRoundTrip<T: Direction.Orientation>(_ value: T) {
                let dir = value.direction
                let back = T(direction: dir)
                #expect(back == value)
            }

            checkRoundTrip(Direction.Horizontal.rightward)
            checkRoundTrip(Direction.Horizontal.leftward)
            checkRoundTrip(Direction.Vertical.upward)
            checkRoundTrip(Direction.Vertical.downward)
            checkRoundTrip(Direction.Depth.forward)
            checkRoundTrip(Direction.Depth.backward)
            checkRoundTrip(Direction.Temporal.future)
            checkRoundTrip(Direction.Temporal.past)
        }

        @Test
        func `Boolean construction selects the corresponding orientation case`() {
            #expect(Direction(true) == .positive)
            #expect(Direction(false) == .negative)
            #expect(Direction.Horizontal(true) == .rightward)
            #expect(Direction.Horizontal(false) == .leftward)
        }

        @Test
        func `Orientation sign predicates distinguish positive and negative cases`() {
            #expect(Direction.positive.isPositive)
            #expect(!Direction.positive.isNegative)
            #expect(Direction.negative.isNegative)
            #expect(!Direction.negative.isPositive)

            #expect(Direction.Horizontal.rightward.isPositive)
            #expect(Direction.Horizontal.leftward.isNegative)
        }

        @Test
        func `Generic function works on any Orientation`() {
            func flip<T: Direction.Orientation>(_ orientation: T) -> T {
                !orientation
            }

            #expect(flip(Direction.positive) == .negative)
            #expect(flip(Direction.Horizontal.rightward) == .leftward)
            #expect(flip(Direction.Vertical.upward) == .downward)
            #expect(flip(Direction.Depth.forward) == .backward)
            #expect(flip(Direction.Temporal.future) == .past)
        }

        @Test
        func `Conversion through Direction preserves orientation across types`() {
            func convert<From: Direction.Orientation, To: Direction.Orientation>(
                _ from: From,
                to _: To.Type
            ) -> To {
                To(direction: from.direction)
            }

            let horizontal: Direction.Horizontal = .rightward
            let vertical: Direction.Vertical = convert(horizontal, to: Direction.Vertical.self)
            #expect(vertical == .upward)

            let depth: Direction.Depth = convert(vertical, to: Direction.Depth.self)
            #expect(depth == .forward)
        }
    }
}

extension `Orientation Tests`.`Orientations preserve opposition and conversions through Direction` {
    @Suite
    struct `Orientation wrappers preserve Direction identity and composition` {
        @Test
        func `Enum Direction and struct orientations are isomorphic`() {

            for dir in Direction.allCases {
                let h = Direction.Horizontal(direction: dir)
                let v = Direction.Vertical(direction: dir)
                let d = Direction.Depth(direction: dir)
                let t = Direction.Temporal(direction: dir)

                #expect(h.direction == dir)
                #expect(v.direction == dir)
                #expect(d.direction == dir)
                #expect(t.direction == dir)
            }
        }

        @Test
        func `Struct wrapping enables composition`() {

            let h: Direction.Horizontal = .rightward

            let dir = h.direction
            #expect(dir == .positive)

            #expect(h.direction.sign == 1)
            #expect(Direction.Horizontal.leftward.direction.sign == -1)
        }
    }
}

extension `Orientation Tests` {
    @Suite
    struct `Orientation laws hold for every orientation` {

        @Test
        func `Laws hold`() {
            func check<O: Direction.Orientation>(_: O.Type) {
                let cases = Direction.Laws.cases(O.self)
                #expect(cases)
                for value in O.allCases {
                    let involution = Direction.Laws.involution(value)
                    let reconstruction = Direction.Laws.reconstruction(value)
                    let opposition = Direction.Laws.opposition(value)
                    #expect(involution)
                    #expect(reconstruction)
                    #expect(opposition)
                }
            }

            check(Direction.self)
            check(Direction.Horizontal.self)
            check(Direction.Vertical.self)
            check(Direction.Depth.self)
            check(Direction.Temporal.self)
        }
    }
}
