import Testing

@testable import Direction

enum `Temporal Orientation Tests` {}

extension `Temporal Orientation Tests` {
    @Suite
    struct `Temporal opposition exchanges its two cases` {
        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `opposite is involution`(temporal: Direction.Temporal) {
            #expect(Direction.Temporal.opposite(of: Direction.Temporal.opposite(of: temporal)) == temporal)
        }

        @Test
        func `opposite maps future to past`() {
            #expect(Direction.Temporal.opposite(of: .future) == .past)
        }

        @Test
        func `opposite maps past to future`() {
            #expect(Direction.Temporal.opposite(of: .past) == .future)
        }
    }
}

extension `Temporal Orientation Tests` {
    @Suite
    struct `Temporal properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `opposite property delegates to static function`(temporal: Direction.Temporal) {
            #expect(temporal.opposite == Direction.Temporal.opposite(of: temporal))
        }

        @Test
        func `direction maps future to positive`() {
            #expect(Direction.Temporal.future.direction == .positive)
        }

        @Test
        func `direction maps past to negative`() {
            #expect(Direction.Temporal.past.direction == .negative)
        }

        @Test
        func `The future predicate identifies the future case`() {
            #expect(Direction.Temporal.future.isFuture)
            #expect(!Direction.Temporal.past.isFuture)
        }

        @Test
        func `The past predicate identifies the past case`() {
            #expect(Direction.Temporal.past.isPast)
            #expect(!Direction.Temporal.future.isPast)
        }

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `The positive predicate identifies positive Temporal values`(temporal: Direction.Temporal) {
            if temporal == .future {
                #expect(temporal.isPositive)
            } else {
                #expect(!temporal.isPositive)
            }
        }

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `The negative predicate identifies negative Temporal values`(temporal: Direction.Temporal) {
            if temporal == .past {
                #expect(temporal.isNegative)
            } else {
                #expect(!temporal.isNegative)
            }
        }
    }
}

extension `Temporal Orientation Tests` {
    @Suite
    struct `Temporal construction maps directions and Boolean values to cases` {
        @Test
        func `init from positive direction creates future`() {
            #expect(Direction.Temporal(direction: .positive) == .future)
        }

        @Test
        func `init from negative direction creates past`() {
            #expect(Direction.Temporal(direction: .negative) == .past)
        }

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `Temporal values round trip through Direction`(temporal: Direction.Temporal) {
            #expect(Direction.Temporal(direction: temporal.direction) == temporal)
        }

        @Test
        func `init from true creates future`() {
            #expect(Direction.Temporal(true) == .future)
        }

        @Test
        func `init from false creates past`() {
            #expect(Direction.Temporal(false) == .past)
        }
    }
}

extension `Temporal Orientation Tests` {
    @Suite
    struct `Temporal cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Temporal.allCases.count == 2)
        }

        @Test
        func `allCases contains future`() {
            #expect(Direction.Temporal.allCases.contains(.future))
        }

        @Test
        func `allCases contains past`() {
            #expect(Direction.Temporal.allCases.contains(.past))
        }

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `Temporal equality is reflexive`(temporal: Direction.Temporal) {
            #expect(temporal == temporal)
        }

        @Test
        func `Temporal inequality is symmetric for distinct cases`() {
            #expect(Direction.Temporal.future != Direction.Temporal.past)
            #expect(Direction.Temporal.past != Direction.Temporal.future)
        }

        @Test
        func `Sets distinguish the two Temporal cases`() {
            let set: Set<Direction.Temporal> = [.future, .past, .future]
            #expect(set.count == 2)
        }

        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `Temporal descriptions name a valid case`(temporal: Direction.Temporal) {
            let desc = temporal.description
            #expect(desc == "future" || desc == "past")
        }
    }
}

extension `Temporal Orientation Tests` {
    @Suite
    struct `Temporal negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Temporal.future, Direction.Temporal.past])
        func `negation operator is involution`(temporal: Direction.Temporal) {
            #expect(!(!temporal) == temporal)
        }

        @Test
        func `negation maps future to past`() {
            #expect(!Direction.Temporal.future == .past)
        }

        @Test
        func `negation maps past to future`() {
            #expect(!Direction.Temporal.past == .future)
        }
    }
}
