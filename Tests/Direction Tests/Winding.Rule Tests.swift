import Testing

@testable import Direction

enum `Winding.Rule Tests` {}

extension `Winding.Rule Tests` {
    @Suite
    struct `Winding rules decide which winding numbers are inside` {
        @Test(arguments: [-4, -3, -2, -1, 1, 2, 3, 4])
        func `Nonzero contains every number but zero`(turns: Int) {
            #expect(Direction.Winding.Rule.nonzero.contains(Direction.Winding.Number(exactly: turns)))
        }

        @Test(arguments: [-3, -1, 1, 3])
        func `Evenodd contains the odd numbers`(turns: Int) {
            #expect(Direction.Winding.Rule.evenodd.contains(Direction.Winding.Number(exactly: turns)))
        }

        @Test(arguments: [-4, -2, 0, 2, 4])
        func `Evenodd excludes the even numbers`(turns: Int) {
            #expect(!Direction.Winding.Rule.evenodd.contains(Direction.Winding.Number(exactly: turns)))
        }

        @Test(arguments: Direction.Winding.Rule.allCases)
        func `No rule contains zero`(rule: Direction.Winding.Rule) {
            #expect(!rule.contains(.zero))
        }

        @Test(arguments: Direction.Winding.Rule.allCases)
        func `A rule answers the same for a number and its negation`(rule: Direction.Winding.Rule) {
            for turns in [0, 1, 2, 3, 4] {
                let number = Direction.Winding.Number(exactly: turns)
                #expect(rule.contains(number) == rule.contains(.zero - number))
            }
        }

        @Test(arguments: [-1, 0, 1])
        func `The two rules agree on minus one, zero and one`(turns: Int) {
            let number = Direction.Winding.Number(exactly: turns)
            #expect(Direction.Winding.Rule.nonzero.contains(number) == Direction.Winding.Rule.evenodd.contains(number))
        }

        @Test
        func `The two rules are listed nonzero first`() {
            #expect(Direction.Winding.Rule.allCases == [.nonzero, .evenodd])
        }
    }
}
