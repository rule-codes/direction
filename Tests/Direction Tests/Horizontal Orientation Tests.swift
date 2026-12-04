import Testing

@testable import Direction

enum `Horizontal Orientation Tests` {}

extension `Horizontal Orientation Tests` {
    @Suite
    struct `Horizontal opposition exchanges its two cases` {
        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `opposite is involution`(horizontal: Direction.Horizontal) {
            #expect(Direction.Horizontal.opposite(of: Direction.Horizontal.opposite(of: horizontal)) == horizontal)
        }

        @Test
        func `opposite maps rightward to leftward`() {
            #expect(Direction.Horizontal.opposite(of: .rightward) == .leftward)
        }

        @Test
        func `opposite maps leftward to rightward`() {
            #expect(Direction.Horizontal.opposite(of: .leftward) == .rightward)
        }
    }
}

extension `Horizontal Orientation Tests` {
    @Suite
    struct `Horizontal properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `opposite property delegates to static function`(horizontal: Direction.Horizontal) {
            #expect(horizontal.opposite == Direction.Horizontal.opposite(of: horizontal))
        }

        @Test
        func `direction maps rightward to positive`() {
            #expect(Direction.Horizontal.rightward.direction == .positive)
        }

        @Test
        func `direction maps leftward to negative`() {
            #expect(Direction.Horizontal.leftward.direction == .negative)
        }

        @Test
        func `The rightward predicate identifies the rightward case`() {
            #expect(Direction.Horizontal.rightward.isRightward)
            #expect(!Direction.Horizontal.leftward.isRightward)
        }

        @Test
        func `The leftward predicate identifies the leftward case`() {
            #expect(Direction.Horizontal.leftward.isLeftward)
            #expect(!Direction.Horizontal.rightward.isLeftward)
        }

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `The positive predicate identifies positive Horizontal values`(horizontal: Direction.Horizontal) {
            if horizontal == .rightward {
                #expect(horizontal.isPositive)
            } else {
                #expect(!horizontal.isPositive)
            }
        }

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `The negative predicate identifies negative Horizontal values`(horizontal: Direction.Horizontal) {
            if horizontal == .leftward {
                #expect(horizontal.isNegative)
            } else {
                #expect(!horizontal.isNegative)
            }
        }
    }
}

extension `Horizontal Orientation Tests` {
    @Suite
    struct `Horizontal construction maps directions and Boolean values to cases` {
        @Test
        func `init from positive direction creates rightward`() {
            #expect(Direction.Horizontal(direction: .positive) == .rightward)
        }

        @Test
        func `init from negative direction creates leftward`() {
            #expect(Direction.Horizontal(direction: .negative) == .leftward)
        }

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `Horizontal values round trip through Direction`(horizontal: Direction.Horizontal) {
            #expect(Direction.Horizontal(direction: horizontal.direction) == horizontal)
        }

        @Test
        func `init from true creates rightward`() {
            #expect(Direction.Horizontal(true) == .rightward)
        }

        @Test
        func `init from false creates leftward`() {
            #expect(Direction.Horizontal(false) == .leftward)
        }
    }
}

extension `Horizontal Orientation Tests` {
    @Suite
    struct `Horizontal cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Horizontal.allCases.count == 2)
        }

        @Test
        func `allCases contains rightward`() {
            #expect(Direction.Horizontal.allCases.contains(.rightward))
        }

        @Test
        func `allCases contains leftward`() {
            #expect(Direction.Horizontal.allCases.contains(.leftward))
        }

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `Horizontal equality is reflexive`(horizontal: Direction.Horizontal) {
            #expect(horizontal == horizontal)
        }

        @Test
        func `Horizontal inequality is symmetric for distinct cases`() {
            #expect(Direction.Horizontal.rightward != Direction.Horizontal.leftward)
            #expect(Direction.Horizontal.leftward != Direction.Horizontal.rightward)
        }

        @Test
        func `Sets distinguish the two Horizontal cases`() {
            let set: Set<Direction.Horizontal> = [.rightward, .leftward, .rightward]
            #expect(set.count == 2)
        }

        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `Horizontal descriptions name a valid case`(horizontal: Direction.Horizontal) {
            let desc = horizontal.description
            #expect(desc == "rightward" || desc == "leftward")
        }
    }
}

extension `Horizontal Orientation Tests` {
    @Suite
    struct `Horizontal negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Horizontal.rightward, Direction.Horizontal.leftward])
        func `negation operator is involution`(horizontal: Direction.Horizontal) {
            #expect(!(!horizontal) == horizontal)
        }

        @Test
        func `negation maps rightward to leftward`() {
            #expect(!Direction.Horizontal.rightward == .leftward)
        }

        @Test
        func `negation maps leftward to rightward`() {
            #expect(!Direction.Horizontal.leftward == .rightward)
        }
    }
}
