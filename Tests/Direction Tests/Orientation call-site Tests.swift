import Direction
import Testing

@Test
func `Named orientations need only the Direction import`() {
    let horizontal: Direction.Horizontal = .rightward
    let vertical: Direction.Vertical = .upward
    let depth: Direction.Depth = .forward
    let temporal: Direction.Temporal = .future

    #expect(horizontal.opposite == .leftward)
    #expect(vertical.opposite == .downward)
    #expect(depth.opposite == .backward)
    #expect(temporal.opposite == .past)
    #expect(horizontal.isRightward && vertical.isUpward)
    #expect(depth.isForward && temporal.isFuture)
}
