import Direction_Test_Support
import Testing

@testable import Direction

enum `Winding Tests` {}

extension `Winding Tests` {
    @Suite
    struct `Winding opposition exchanges its two cases` {
        @Test(arguments: [Direction.Winding.clockwise, Direction.Winding.counterclockwise])
        func `opposite is involution`(winding: Direction.Winding) {
            #expect(Direction.Winding.opposite(of: Direction.Winding.opposite(of: winding)) == winding)
        }

        @Test
        func `opposite maps clockwise to counterclockwise`() {
            #expect(Direction.Winding.opposite(of: .clockwise) == .counterclockwise)
        }

        @Test
        func `opposite maps counterclockwise to clockwise`() {
            #expect(Direction.Winding.opposite(of: .counterclockwise) == .clockwise)
        }
    }
}

extension `Winding Tests` {
    @Suite
    struct `Winding properties preserve case identity and directional meaning` {
        @Test(arguments: [Direction.Winding.clockwise, Direction.Winding.counterclockwise])
        func `opposite property delegates to static function`(winding: Direction.Winding) {
            #expect(winding.opposite == Direction.Winding.opposite(of: winding))
        }

        @Test
        func `cw is alias for clockwise`() {
            #expect(Direction.Winding.cw == .clockwise)
        }

        @Test
        func `ccw is alias for counterclockwise`() {
            #expect(Direction.Winding.ccw == .counterclockwise)
        }
    }
}

extension `Winding Tests` {
    @Suite
    struct `Winding negation exchanges cases and is involutive` {
        @Test(arguments: [Direction.Winding.clockwise, Direction.Winding.counterclockwise])
        func `negation operator is involution`(winding: Direction.Winding) {
            #expect(!(!winding) == winding)
        }

        @Test
        func `negation maps clockwise to counterclockwise`() {
            #expect(!Direction.Winding.clockwise == .counterclockwise)
        }

        @Test
        func `negation maps counterclockwise to clockwise`() {
            #expect(!Direction.Winding.counterclockwise == .clockwise)
        }
    }
}

extension `Winding Tests` {
    @Suite
    struct `Winding cases support enumeration equality and hashing` {
        @Test
        func `allCases contains exactly two cases`() {
            #expect(Direction.Winding.allCases.count == 2)
        }

        @Test
        func `allCases contains clockwise`() {
            #expect(Direction.Winding.allCases.contains(.clockwise))
        }

        @Test
        func `allCases contains counterclockwise`() {
            #expect(Direction.Winding.allCases.contains(.counterclockwise))
        }

        @Test(arguments: [Direction.Winding.clockwise, Direction.Winding.counterclockwise])
        func `Winding equality is reflexive`(winding: Direction.Winding) {
            #expect(winding == winding)
        }

        @Test
        func `Winding inequality is symmetric for distinct cases`() {
            #expect(Direction.Winding.clockwise != Direction.Winding.counterclockwise)
            #expect(Direction.Winding.counterclockwise != Direction.Winding.clockwise)
        }

        @Test
        func `Sets distinguish the two Winding cases`() {
            let set: Set<Direction.Winding> = [.clockwise, .counterclockwise, .clockwise]
            #expect(set.count == 2)
        }
    }
}

extension `Winding Tests` {
    @Suite
    struct `Winding is an orientation` {
        @Test
        func `counterclockwise is the positive sense`() {
            #expect(Direction.Winding.counterclockwise.direction == .positive)
            #expect(Direction.Winding.clockwise.direction == .negative)
        }

        @Test(arguments: Direction.Winding.allCases)
        func `The orientation laws hold`(value: Direction.Winding) {
            #expect(Direction.Laws.involution(value))
            #expect(Direction.Laws.reconstruction(value))
            #expect(Direction.Laws.opposition(value))
            #expect(Direction.Laws.cases(Direction.Winding.self))
        }
    }
}
