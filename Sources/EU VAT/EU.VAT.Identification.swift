extension EU.VAT {
    public struct Identification: Sendable, Hashable {
        public let prefix: EU.VAT.Identification.Prefix

        /// The national number, upper-cased.
        public let number: String
    }
}
