extension EU.VAT {
    @frozen public struct Identification: Sendable, Hashable {
        public let prefix: EU.VAT.Identification.Prefix

        public let number: String
    }
}
