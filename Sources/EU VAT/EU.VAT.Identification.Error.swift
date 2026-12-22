extension EU.VAT.Identification {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidPrefix(String)
        case invalidLength(Int)
        case invalidCharacter
    }
}

extension EU.VAT.Identification.Error: Swift.Hashable {}
