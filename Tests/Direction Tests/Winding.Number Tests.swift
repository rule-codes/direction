import Testing

@testable import Direction

enum `Winding.Number Tests` {}

extension `Winding.Number Tests` {
    @Suite
    struct `Winding numbers are signed counts of turns` {
        @Test
        func `A number keeps the turns it was built from`() {
            #expect(Direction.Winding.Number(Int8(-3)).turns == -3)
            #expect((2 as Direction.Winding.Number).turns == 2)
            #expect(Direction.Winding.Number.zero.turns == 0)
        }

        @Test
        func `Numbers add and subtract as their turns do`() {
            let two: Direction.Winding.Number = 2
            let three: Direction.Winding.Number = 3
            #expect(two + three == 5)
            #expect(two - three == -1)
            #expect(two + .zero == two)
        }

        @Test
        func `Negation reverses the count`() {
            let two: Direction.Winding.Number = 2
            #expect(-two == Direction.Winding.Number(-2))
            #expect(-(-two) == two)
            #expect(two + -two == .zero)
        }

        @Test
        func `The sign of the count names the sense of the turns`() {
            #expect((2 as Direction.Winding.Number).winding == .counterclockwise)
            #expect((-1 as Direction.Winding.Number).winding == .clockwise)
            #expect(Direction.Winding.Number.zero.winding == nil)
        }

        @Test
        func `Numbers order as their turns do`() {
            #expect((-1 as Direction.Winding.Number) < 0)
            #expect((0 as Direction.Winding.Number) < 1)
            #expect(!((1 as Direction.Winding.Number) < 1))
        }
    }
}
