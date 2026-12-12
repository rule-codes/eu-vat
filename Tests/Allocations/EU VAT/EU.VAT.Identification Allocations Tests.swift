#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import EU_VAT
    import Testing

    extension Allocations {
        nonisolated(unsafe) static let identification: EU.VAT.Identification = try! EU.VAT.Identification("NL123456789B01")

        @Test
        func `EU.VAT.Identification.init(_:) makes no allocation`() {
            Self.record("EU.VAT.Identification.init(_:)", expected: 0) {
                Benchmark.consume(try? EU.VAT.Identification("NL123456789B01"))
            }
        }

        @Test
        func `EU.VAT.Identification.description makes at most one allocation`() {
            Self.record("EU.VAT.Identification.description", expected: 1) {
                Benchmark.consume(Self.identification.description)
            }
        }
    }
#endif
