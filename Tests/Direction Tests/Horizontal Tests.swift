import Testing

@testable import Direction

enum `Horizontal Tests` {}

extension `Horizontal Tests` {
    @Suite
    struct `Horizontal preserves intrinsic opposition predicates and conformances` {

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `opposite is intrinsic and involutive`(_ value: Direction.Horizontal) {
            #expect(value.opposite == Direction.Horizontal.opposite(of: value))
            #expect(value.opposite.opposite == value)
        }

        @Test
        func `directional predicates describe cases`() {
            #expect(Direction.Horizontal.rightward.isRightward)
            #expect(!Direction.Horizontal.rightward.isLeftward)
            #expect(Direction.Horizontal.leftward.isLeftward)
            #expect(!Direction.Horizontal.leftward.isRightward)
        }

        @Test
        func `intrinsic conformances remain available`() {
            #expect(Direction.Horizontal.allCases == [.rightward, .leftward])
            #expect(Direction.Horizontal.rightward.description == "rightward")
            #expect(Direction.Horizontal.leftward.description == "leftward")
        }
    }
}
