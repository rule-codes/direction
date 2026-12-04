import Testing

@testable import Direction

enum `Depth Tests` {}

extension `Depth Tests` {
    @Suite
    struct `Depth preserves intrinsic opposition predicates and conformances` {

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `opposite is intrinsic and involutive`(_ value: Direction.Depth) {
            #expect(value.opposite == Direction.Depth.opposite(of: value))
            #expect(value.opposite.opposite == value)
        }

        @Test
        func `directional predicates describe cases`() {
            #expect(Direction.Depth.forward.isForward)
            #expect(!Direction.Depth.forward.isBackward)
            #expect(Direction.Depth.backward.isBackward)
            #expect(!Direction.Depth.backward.isForward)
        }

        @Test
        func `intrinsic conformances remain available`() {
            #expect(Direction.Depth.allCases == [.forward, .backward])
            #expect(Direction.Depth.forward.description == "forward")
            #expect(Direction.Depth.backward.description == "backward")
        }
    }
}
