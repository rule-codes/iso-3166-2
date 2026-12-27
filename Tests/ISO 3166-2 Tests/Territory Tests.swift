import Foundation
import ISO_3166_1
import Testing

@testable import ISO_3166_2

enum `Territory Tests` {}

extension `Territory Tests` {
    @Suite
    struct Subdivision {
        @Test
        func `a listed subdivision in any case is one lower-case value`() throws {
            #expect(try ISO.`3166`.`2`.Subdivision("US-NV") == ISO.`3166`.`2`.Subdivision("us-nv"))
            #expect(try ISO.`3166`.`2`.Subdivision("Us-Nv").description == "us-nv")
        }

        @Test
        func `an unlisted subdivision is refused`() {
            #expect(throws: ISO.`3166`.`2`.Subdivision.Error.invalidSubdivisionCode("us-zz")) {
                try ISO.`3166`.`2`.Subdivision("us-zz")
            }
        }

        @Test
        func `a code without one hyphen is refused`() {
            #expect(throws: ISO.`3166`.`2`.Subdivision.Error.invalidFormat("usnv")) {
                try ISO.`3166`.`2`.Subdivision("usnv")
            }
            #expect(throws: ISO.`3166`.`2`.Subdivision.Error.invalidFormat("us-nv-x")) {
                try ISO.`3166`.`2`.Subdivision("us-nv-x")
            }
        }

        @Test
        func `a country with a digit and a region with a sign are refused`() {
            for code in ["u1-nv", "us-n!"] {
                #expect(throws: ISO.`3166`.`2`.Subdivision.Error.invalidCharacters(code)) {
                    try ISO.`3166`.`2`.Subdivision(code)
                }
            }
        }

        @Test
        func `a Kelvin sign is refused`() {
            #expect(throws: ISO.`3166`.`2`.Subdivision.Error.self) { try ISO.`3166`.`2`.Subdivision("us-\u{212A}y") }
        }

        @Test
        func `a subdivision names its country`() throws {
            #expect(try ISO.`3166`.`2`.Subdivision("nl-nh").country == .nl)
        }

        @Test
        func `a listed subdivision starts with the code of its country`() {
            for subdivision in ISO.`3166`.`2`.Subdivision.allCases {
                #expect(subdivision.value.hasPrefix(subdivision.country.value + "-"))
            }
        }

        @Test
        func `subdivisions of one country differ by their region`() throws {
            let holland = try ISO.`3166`.`2`.Subdivision("nl-nh")
            #expect(try holland != ISO.`3166`.`2`.Subdivision("nl-zh"))
            #expect(try Set([holland, ISO.`3166`.`2`.Subdivision("NL-NH")]).count == 1)
        }

        @Test
        func `every listed subdivision belongs to an assigned country`() {
            for subdivision in ISO.`3166`.`2`.Subdivision.allCases {
                #expect(throws: Never.self) { try ISO.`3166`.`1`.Alpha2(subdivision.value.prefix(2)) }
            }
        }

        @Test
        func `a subdivision encodes as one string and decoding checks it`() throws {
            let data = try JSONEncoder().encode(try ISO.`3166`.`2`.Subdivision("NL-NH"))
            #expect(String(decoding: data, as: UTF8.self) == "\"nl-nh\"")
            #expect(try JSONDecoder().decode(ISO.`3166`.`2`.Subdivision.self, from: data).country == .nl)
            #expect(throws: (any Swift.Error).self) {
                try JSONDecoder().decode(ISO.`3166`.`2`.Subdivision.self, from: Data("\"nl-zz\"".utf8))
            }
        }
    }

    @Suite
    struct Territory {
        @Test
        func `two assigned letters are a country`() throws {
            #expect(try ISO.`3166`.`2`.Territory("NL") == .country(.nl))
        }

        @Test
        func `two reserved letters are exceptional`() throws {
            #expect(try ISO.`3166`.`2`.Territory("EU") == .exceptional(.eu))
        }

        @Test
        func `a hyphen makes a subdivision`() throws {
            #expect(try ISO.`3166`.`2`.Territory("US-NV") == .subdivision(ISO.`3166`.`2`.Subdivision("us-nv")))
        }

        @Test
        func `an unassigned code is refused`() {
            #expect(throws: ISO.`3166`.`2`.Territory.Error.self) { try ISO.`3166`.`2`.Territory("zz") }
            #expect(throws: ISO.`3166`.`2`.Territory.Error.self) { try ISO.`3166`.`2`.Territory("zz-01") }
            #expect(throws: ISO.`3166`.`2`.Territory.Error.self) { try ISO.`3166`.`2`.Territory("nld") }
        }

        @Test
        func `a territory prints its lower-case code`() throws {
            #expect(try ISO.`3166`.`2`.Territory("NL").description == "nl")
            #expect(try ISO.`3166`.`2`.Territory("US-NV").description == "us-nv")
            #expect(try ISO.`3166`.`2`.Territory("EU").description == "eu")
        }

        @Test
        func `every listed territory reads back from its code, and no code is listed twice`() throws {
            let territories = ISO.`3166`.`2`.Territory.allCases
            for territory in territories {
                #expect(try ISO.`3166`.`2`.Territory(territory.value) == territory)
            }
            #expect(Set(territories.map(\.value)).count == territories.count)
        }

        @Test
        func `no code is both a country and exceptional`() {
            for exceptional in ISO.`3166`.`1`.Exceptional.allCases {
                #expect(throws: ISO.`3166`.`1`.Alpha2.Error.invalidAlpha2Code(exceptional.value)) {
                    try ISO.`3166`.`1`.Alpha2(exceptional.value)
                }
            }
        }

        @Test
        func `a territory encodes as one string`() throws {
            let data = try JSONEncoder().encode(ISO.`3166`.`2`.Territory.exceptional(.eu))
            #expect(String(decoding: data, as: UTF8.self) == "\"eu\"")
            #expect(try JSONDecoder().decode(ISO.`3166`.`2`.Territory.self, from: Data("\"US-NV\"".utf8)).description == "us-nv")
        }
    }
}
