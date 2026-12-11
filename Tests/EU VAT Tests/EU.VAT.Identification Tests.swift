import EU_VAT
import Testing

enum `EU.VAT.Identification Tests` {}

extension `EU.VAT.Identification Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `EU.VAT.Identification Tests`.Test.Unit {

    @Test(arguments: [
        ("NL000099998B57", EU.VAT.Identification.Prefix.nl, "000099998B57"),
        ("DE123456789", .de, "123456789"),
        ("EL123456789", .el, "123456789"),
        ("FRXX123456789", .fr, "XX123456789"),
        ("IE1234567FA", .ie, "1234567FA"),
        ("IE1+23456A", .ie, "1+23456A"),
        ("XI123456789", .xi, "123456789"),
    ])
    func `well-formed numbers split into prefix and number`(
        text: String,
        prefix: EU.VAT.Identification.Prefix,
        number: String
    ) throws {
        let identification = try EU.VAT.Identification(text)
        #expect(identification.prefix == prefix)
        #expect(identification.number == number)
        #expect(identification.description == text)
    }

    @Test
    func `Greece's ISO code is not its VAT prefix`() {
        #expect(throws: EU.VAT.Identification.Error.invalidPrefix("GR")) {
            try EU.VAT.Identification("GR123456789")
        }
    }

    @Test
    func `prefixes outside the Union are refused`() {
        #expect(throws: EU.VAT.Identification.Error.invalidPrefix("GB")) {
            try EU.VAT.Identification("GB123456789")
        }
        #expect(throws: EU.VAT.Identification.Error.invalidPrefix("US")) {
            try EU.VAT.Identification("US123456789")
        }
    }

    @Test
    func `there are 28 prefixes, the 27 member states and Northern Ireland`() {
        #expect(EU.VAT.Identification.Prefix.allCases.count == 28)
    }
}

extension `EU.VAT.Identification Tests`.Test.`Edge Case` {

    @Test
    func `a lower-case number is upper-cased, so both cases are the same identification`() throws {
        let lower = try EU.VAT.Identification("NL000099998b57")
        let upper = try EU.VAT.Identification("NL000099998B57")
        #expect(lower.number == "000099998B57")
        #expect(lower.description == "NL000099998B57")
        #expect(lower == upper)
        #expect(lower.hashValue == upper.hashValue)
    }

    @Test
    func `a lower-case prefix is refused`() {
        #expect(throws: EU.VAT.Identification.Error.invalidPrefix("nl")) {
            try EU.VAT.Identification("nl000099998B57")
        }
    }

    @Test
    func `numbers shorter than two or longer than twelve characters are refused`() {
        #expect(throws: EU.VAT.Identification.Error.invalidLength(1)) {
            try EU.VAT.Identification("NL1")
        }
        #expect(throws: EU.VAT.Identification.Error.invalidLength(13)) {
            try EU.VAT.Identification("NL1234567890123")
        }
        #expect(throws: EU.VAT.Identification.Error.invalidPrefix("")) {
            try EU.VAT.Identification("")
        }
    }

    @Test
    func `spaces and other separators are refused`() {
        #expect(throws: EU.VAT.Identification.Error.invalidCharacter) {
            try EU.VAT.Identification("NL 000099998B57")
        }
        #expect(throws: EU.VAT.Identification.Error.invalidCharacter) {
            try EU.VAT.Identification("NL000099998-B57")
        }
    }

    @Test
    func `non-ASCII characters are refused`() {
        #expect(throws: EU.VAT.Identification.Error.invalidCharacter) {
            try EU.VAT.Identification("NL0\u{301}00099998B57")
        }
    }
}

extension `EU.VAT.Identification Tests`.Test.`Edge Case` {

    @Test(arguments: [
        ("GB1234567890123-", EU.VAT.Identification.Error.invalidPrefix("GB")),
        ("NL1234567890123-", .invalidCharacter),
        ("NL1234567890123", .invalidLength(13)),
    ])
    func `checks run in the order prefix, characters, length`(
        text: String,
        refusal: EU.VAT.Identification.Error
    ) {
        #expect(throws: refusal) {
            try EU.VAT.Identification(text)
        }
    }
}
