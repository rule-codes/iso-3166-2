import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`2` {

    public struct Subdivision: Sendable {

        public let value: String

        public let country: ISO.`3166`.`1`.Alpha2

        public init(_ value: some StringProtocol) throws(Error) {
            guard value.allSatisfy({ $0.isASCII }) else {
                throw Subdivision.Error.invalidCharacters(String(value))
            }

            let normalized = value.lowercased()
            guard let dash = normalized.firstIndex(of: "-") else {
                throw Subdivision.Error.invalidFormat(normalized)
            }
            let country = normalized[..<dash]
            let region = normalized[normalized.index(after: dash)...]

            guard country.count == 2, (1...3).contains(region.count), !region.contains("-") else {
                throw Subdivision.Error.invalidFormat(normalized)
            }

            guard country.allSatisfy({ $0.ascii.isLetter }),
                region.allSatisfy({ $0.ascii.isLetter || $0.ascii.isDigit })
            else {
                throw Subdivision.Error.invalidCharacters(normalized)
            }

            guard let listed = Self.listed[normalized] else {
                throw Subdivision.Error.invalidSubdivisionCode(normalized)
            }

            self = listed
        }
    }
}

extension ISO.`3166`.`2`.Subdivision {

    internal init(country: ISO.`3166`.`1`.Alpha2, region: some StringProtocol) {
        self.value = "\(country.value)-\(region)"
        self.country = country
    }

    private static let listed: [String: Self] = allCases.reduce(into: [:]) { listed, subdivision in
        listed[subdivision.value] = subdivision
    }
}

extension ISO.`3166`.`2`.Subdivision: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(value)
    }

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.value == rhs.value
    }
}

extension ISO.`3166`.`2`.Subdivision: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`2`.Subdivision: Codable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif
