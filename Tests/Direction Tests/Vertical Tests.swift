import Testing

@testable import Direction

enum `Vertical Tests` {}

extension `Vertical Tests` {
    @Suite
    struct `Vertical preserves intrinsic opposition predicates and conformances` {

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `opposite is intrinsic and involutive`(_ value: Direction.Vertical) {
            #expect(value.opposite == Direction.Vertical.opposite(of: value))
            #expect(value.opposite.opposite == value)
        }

        @Test
        func `directional predicates describe cases`() {
            #expect(Direction.Vertical.upward.isUpward)
            #expect(!Direction.Vertical.upward.isDownward)
            #expect(Direction.Vertical.downward.isDownward)
            #expect(!Direction.Vertical.downward.isUpward)
        }

        @Test
        func `intrinsic conformances remain available`() {
            #expect(Direction.Vertical.allCases == [.upward, .downward])
            #expect(Direction.Vertical.upward.description == "upward")
            #expect(Direction.Vertical.downward.description == "downward")
        }
    }
}
