import Testing

@testable import Direction

enum `Temporal Tests` {}

extension `Temporal Tests` {
    @Suite
    struct `Temporal preserves intrinsic opposition predicates and conformances` {

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `opposite is intrinsic and involutive`(_ value: Direction.Temporal) {
            #expect(value.opposite == Direction.Temporal.opposite(of: value))
            #expect(value.opposite.opposite == value)
        }

        @Test
        func `directional predicates describe cases`() {
            #expect(Direction.Temporal.future.isFuture)
            #expect(!Direction.Temporal.future.isPast)
            #expect(Direction.Temporal.past.isPast)
            #expect(!Direction.Temporal.past.isFuture)
        }

        @Test
        func `intrinsic conformances remain available`() {
            #expect(Direction.Temporal.allCases == [.future, .past])
            #expect(Direction.Temporal.future.description == "future")
            #expect(Direction.Temporal.past.description == "past")
        }
    }
}
