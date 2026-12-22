import Direction_Test_Support
import Testing

@testable import Direction

enum `Chirality Tests` {}

extension `Chirality Tests` {
    @Suite
    struct `Chirality opposition exchanges its two cases` {
        @Test(arguments: [Direction.Chirality.left, Direction.Chirality.right])
        func `opposite is involution`(chirality: Direction.Chirality) {
            #expect(Direction.Chirality.opposite(of: Direction.Chirality.opposite(of: chirality)) == chirality)
        }

        @Test
        func `opposite maps left to right`() {
            #expect(Direction.Chirality.opposite(of: .left) == .right)
        }

        @Test
        func `opposite maps right to left`() {
            #expect(Direction.Chirality.opposite(of: .right) == .left)
        }
    }
}

extension `Chirality Tests` {
    @Suite
    struct `Chirality properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Chirality.left, Direction.Chirality.right])
        func `opposite property delegates to static function`(chirality: Direction.Chirality) {
            #expect(chirality.opposite == Direction.Chirality.opposite(of: chirality))
        }

        @Test(arguments: [Direction.Chirality.left, Direction.Chirality.right])
        func `mirrored is alias for opposite`(chirality: Direction.Chirality) {
            #expect(chirality.mirrored == chirality.opposite)
        }

        @Test
        func `Standard chirality uses the right handed coordinate system`() {
            #expect(Direction.Chirality.standard == .right)
        }

        @Test
        func `DirectX chirality uses the left handed coordinate system`() {
            #expect(Direction.Chirality.directX == .left)
        }
    }
}

extension `Chirality Tests` {
    @Suite
    struct `Chirality negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Chirality.left, Direction.Chirality.right])
        func `negation operator is involution`(chirality: Direction.Chirality) {
            #expect(!(!chirality) == chirality)
        }

        @Test
        func `negation maps left to right`() {
            #expect(!Direction.Chirality.left == .right)
        }

        @Test
        func `negation maps right to left`() {
            #expect(!Direction.Chirality.right == .left)
        }
    }
}

extension `Chirality Tests` {
    @Suite
    struct `Chirality cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Chirality.allCases.count == 2)
        }

        @Test
        func `allCases contains left`() {
            #expect(Direction.Chirality.allCases.contains(.left))
        }

        @Test
        func `allCases contains right`() {
            #expect(Direction.Chirality.allCases.contains(.right))
        }

        @Test(arguments: [Direction.Chirality.left, Direction.Chirality.right])
        func `Chirality equality is reflexive`(chirality: Direction.Chirality) {
            #expect(chirality == chirality)
        }

        @Test
        func `Chirality inequality is symmetric for distinct cases`() {
            #expect(Direction.Chirality.left != Direction.Chirality.right)
            #expect(Direction.Chirality.right != Direction.Chirality.left)
        }

        @Test
        func `Sets distinguish the two Chirality cases`() {
            let set: Set<Direction.Chirality> = [.left, .right, .left]
            #expect(set.count == 2)
        }
    }
}

extension `Chirality Tests` {
    @Suite
    struct `Chirality is an orientation` {
        @Test
        func `right is the positive sense`() {
            #expect(Direction.Chirality.right.direction == .positive)
            #expect(Direction.Chirality.left.direction == .negative)
        }

        @Test(arguments: Direction.Chirality.allCases)
        func `The orientation laws hold`(value: Direction.Chirality) {
            #expect(Direction.Laws.involution(value))
            #expect(Direction.Laws.reconstruction(value))
            #expect(Direction.Laws.opposition(value))
            #expect(Direction.Laws.cases(Direction.Chirality.self))
        }
    }
}
