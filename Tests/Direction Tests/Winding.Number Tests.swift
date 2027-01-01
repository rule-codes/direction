import Standard_Library_Extensions_Test_Support
import Testing

@testable import Direction

enum `Winding.Number Tests` {}

extension `Winding.Number Tests` {
    @Suite
    struct `Winding numbers are signed counts of turns` {
        @Test
        func `A number keeps the turns it was built from`() {
            #expect(Direction.Winding.Number(exactly: -3).turns == -3)
            #expect(Direction.Winding.Number(exactly: .max).turns == .max)
            #expect(Direction.Winding.Number(exactly: .min).turns == .min)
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
        func `Subtracting from zero reverses the count`() {
            let two: Direction.Winding.Number = 2
            #expect(.zero - two == Direction.Winding.Number(exactly: -2))
            #expect(.zero - (.zero - two) == two)
            #expect(two + (.zero - two) == .zero)
        }

        @Test
        func `Sums and differences reach the largest and the smallest count`() {
            #expect(Direction.Winding.Number(exactly: .max - 1) + 1 == Direction.Winding.Number(exactly: .max))
            #expect(Direction.Winding.Number(exactly: .min + 1) - 1 == Direction.Winding.Number(exactly: .min))
        }

        @Test(.hang)
        func `A sum past the largest count stops the program`() async {
            await #expect(processExitsWith: .failure) {
                print(Direction.Winding.Number(exactly: .max) + 1)
            }
        }

        @Test(.hang)
        func `A difference past the smallest count stops the program`() async {
            await #expect(processExitsWith: .failure) {
                print(Direction.Winding.Number(exactly: .min) - 1)
            }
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
