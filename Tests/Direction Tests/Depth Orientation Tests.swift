import Testing

@testable import Direction

enum `Depth Orientation Tests` {}

extension `Depth Orientation Tests` {
    @Suite
    struct `Depth opposition exchanges its two cases` {
        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `opposite is involution`(depth: Direction.Depth) {
            #expect(Direction.Depth.opposite(of: Direction.Depth.opposite(of: depth)) == depth)
        }

        @Test
        func `opposite maps forward to backward`() {
            #expect(Direction.Depth.opposite(of: .forward) == .backward)
        }

        @Test
        func `opposite maps backward to forward`() {
            #expect(Direction.Depth.opposite(of: .backward) == .forward)
        }
    }
}

extension `Depth Orientation Tests` {
    @Suite
    struct `Depth properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `opposite property delegates to static function`(depth: Direction.Depth) {
            #expect(depth.opposite == Direction.Depth.opposite(of: depth))
        }

        @Test
        func `direction maps forward to positive`() {
            #expect(Direction.Depth.forward.direction == .positive)
        }

        @Test
        func `direction maps backward to negative`() {
            #expect(Direction.Depth.backward.direction == .negative)
        }

        @Test
        func `The forward predicate identifies the forward case`() {
            #expect(Direction.Depth.forward.isForward)
            #expect(!Direction.Depth.backward.isForward)
        }

        @Test
        func `The backward predicate identifies the backward case`() {
            #expect(Direction.Depth.backward.isBackward)
            #expect(!Direction.Depth.forward.isBackward)
        }

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `The positive predicate identifies positive Depth values`(depth: Direction.Depth) {
            if depth == .forward {
                #expect(depth.isPositive)
            } else {
                #expect(!depth.isPositive)
            }
        }

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `The negative predicate identifies negative Depth values`(depth: Direction.Depth) {
            if depth == .backward {
                #expect(depth.isNegative)
            } else {
                #expect(!depth.isNegative)
            }
        }
    }
}

extension `Depth Orientation Tests` {
    @Suite
    struct `Depth construction maps directions and Boolean values to cases` {
        @Test
        func `init from positive direction creates forward`() {
            #expect(Direction.Depth(direction: .positive) == .forward)
        }

        @Test
        func `init from negative direction creates backward`() {
            #expect(Direction.Depth(direction: .negative) == .backward)
        }

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `Depth values round trip through Direction`(depth: Direction.Depth) {
            #expect(Direction.Depth(direction: depth.direction) == depth)
        }

        @Test
        func `init from true creates forward`() {
            #expect(Direction.Depth(true) == .forward)
        }

        @Test
        func `init from false creates backward`() {
            #expect(Direction.Depth(false) == .backward)
        }
    }
}

extension `Depth Orientation Tests` {
    @Suite
    struct `Depth cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Depth.allCases.count == 2)
        }

        @Test
        func `allCases contains forward`() {
            #expect(Direction.Depth.allCases.contains(.forward))
        }

        @Test
        func `allCases contains backward`() {
            #expect(Direction.Depth.allCases.contains(.backward))
        }

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `Depth equality is reflexive`(depth: Direction.Depth) {
            #expect(depth == depth)
        }

        @Test
        func `Depth inequality is symmetric for distinct cases`() {
            #expect(Direction.Depth.forward != Direction.Depth.backward)
            #expect(Direction.Depth.backward != Direction.Depth.forward)
        }

        @Test
        func `Sets distinguish the two Depth cases`() {
            let set: Set<Direction.Depth> = [.forward, .backward, .forward]
            #expect(set.count == 2)
        }

        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `Depth descriptions name a valid case`(depth: Direction.Depth) {
            let desc = depth.description
            #expect(desc == "forward" || desc == "backward")
        }
    }
}

extension `Depth Orientation Tests` {
    @Suite
    struct `Depth negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Depth.forward, Direction.Depth.backward])
        func `negation operator is involution`(depth: Direction.Depth) {
            #expect(!(!depth) == depth)
        }

        @Test
        func `negation maps forward to backward`() {
            #expect(!Direction.Depth.forward == .backward)
        }

        @Test
        func `negation maps backward to forward`() {
            #expect(!Direction.Depth.backward == .forward)
        }
    }
}
