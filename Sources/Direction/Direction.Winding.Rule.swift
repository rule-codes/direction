extension Direction.Winding {

    /// Which winding numbers count as inside a closed curve.
    public enum Rule: Sendable, Hashable, CaseIterable {

        case nonzero

        case evenodd
    }
}

extension Direction.Winding.Rule {

    @inlinable
    public func contains(_ number: Direction.Winding.Number) -> Bool {
        switch self {
        case .nonzero: return number.turns != 0
        case .evenodd: return !number.turns.isMultiple(of: 2)
        }
    }
}

#if !hasFeature(Embedded)
    extension Direction.Winding.Rule: Swift::Codable {}
#endif
