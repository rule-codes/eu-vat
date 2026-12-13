#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import EU_VAT
    import Testing

    extension Allocations {
        static let identification: EU.VAT.Identification = {
            do throws(EU.VAT.Identification.Error) {
                return try EU.VAT.Identification("NL123456789B01")
            } catch {
                fatalError("\(error)")
            }
        }()

        @Test
        func `EU.VAT.Identification.init(_:) makes no allocation`() {
            Self.record("EU.VAT.Identification.init(_:)", expected: 0) {
                do throws(EU.VAT.Identification.Error) {
                    Benchmark.consume(try EU.VAT.Identification("NL123456789B01"))
                } catch {
                    Benchmark.consume(error)
                }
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
