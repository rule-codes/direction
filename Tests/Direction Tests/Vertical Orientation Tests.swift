import Testing

@testable import Direction

enum `Vertical Orientation Tests` {}

extension `Vertical Orientation Tests` {
    @Suite
    struct `Vertical opposition exchanges its two cases` {
        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `opposite is involution`(vertical: Direction.Vertical) {
            #expect(Direction.Vertical.opposite(of: Direction.Vertical.opposite(of: vertical)) == vertical)
        }

        @Test
        func `opposite maps upward to downward`() {
            #expect(Direction.Vertical.opposite(of: .upward) == .downward)
        }

        @Test
        func `opposite maps downward to upward`() {
            #expect(Direction.Vertical.opposite(of: .downward) == .upward)
        }
    }
}

extension `Vertical Orientation Tests` {
    @Suite
    struct `Vertical properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `opposite property delegates to static function`(vertical: Direction.Vertical) {
            #expect(vertical.opposite == Direction.Vertical.opposite(of: vertical))
        }

        @Test
        func `direction maps upward to positive`() {
            #expect(Direction.Vertical.upward.direction == .positive)
        }

        @Test
        func `direction maps downward to negative`() {
            #expect(Direction.Vertical.downward.direction == .negative)
        }

        @Test
        func `The upward predicate identifies the upward case`() {
            #expect(Direction.Vertical.upward.isUpward)
            #expect(!Direction.Vertical.downward.isUpward)
        }

        @Test
        func `The downward predicate identifies the downward case`() {
            #expect(Direction.Vertical.downward.isDownward)
            #expect(!Direction.Vertical.upward.isDownward)
        }

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `The positive predicate identifies positive Vertical values`(vertical: Direction.Vertical) {
            if vertical == .upward {
                #expect(vertical.isPositive)
            } else {
                #expect(!vertical.isPositive)
            }
        }

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `The negative predicate identifies negative Vertical values`(vertical: Direction.Vertical) {
            if vertical == .downward {
                #expect(vertical.isNegative)
            } else {
                #expect(!vertical.isNegative)
            }
        }
    }
}

extension `Vertical Orientation Tests` {
    @Suite
    struct `Vertical construction maps directions and Boolean values to cases` {
        @Test
        func `init from positive direction creates upward`() {
            #expect(Direction.Vertical(direction: .positive) == .upward)
        }

        @Test
        func `init from negative direction creates downward`() {
            #expect(Direction.Vertical(direction: .negative) == .downward)
        }

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `Vertical values round trip through Direction`(vertical: Direction.Vertical) {
            #expect(Direction.Vertical(direction: vertical.direction) == vertical)
        }

        @Test
        func `init from true creates upward`() {
            #expect(Direction.Vertical(true) == .upward)
        }

        @Test
        func `init from false creates downward`() {
            #expect(Direction.Vertical(false) == .downward)
        }
    }
}

extension `Vertical Orientation Tests` {
    @Suite
    struct `Vertical cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Vertical.allCases.count == 2)
        }

        @Test
        func `allCases contains upward`() {
            #expect(Direction.Vertical.allCases.contains(.upward))
        }

        @Test
        func `allCases contains downward`() {
            #expect(Direction.Vertical.allCases.contains(.downward))
        }

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `Vertical equality is reflexive`(vertical: Direction.Vertical) {
            #expect(vertical == vertical)
        }

        @Test
        func `Vertical inequality is symmetric for distinct cases`() {
            #expect(Direction.Vertical.upward != Direction.Vertical.downward)
            #expect(Direction.Vertical.downward != Direction.Vertical.upward)
        }

        @Test
        func `Sets distinguish the two Vertical cases`() {
            let set: Set<Direction.Vertical> = [.upward, .downward, .upward]
            #expect(set.count == 2)
        }

        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `Vertical descriptions name a valid case`(vertical: Direction.Vertical) {
            let desc = vertical.description
            #expect(desc == "upward" || desc == "downward")
        }
    }
}

extension `Vertical Orientation Tests` {
    @Suite
    struct `Vertical negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Vertical.upward, Direction.Vertical.downward])
        func `negation operator is involution`(vertical: Direction.Vertical) {
            #expect(!(!vertical) == vertical)
        }

        @Test
        func `negation maps upward to downward`() {
            #expect(!Direction.Vertical.upward == .downward)
        }

        @Test
        func `negation maps downward to upward`() {
            #expect(!Direction.Vertical.downward == .upward)
        }
    }
}
