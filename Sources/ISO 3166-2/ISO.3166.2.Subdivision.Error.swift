extension ISO.`3166`.`2`.Subdivision {

    public enum Error: Swift::Error, Equatable {

        case invalidFormat(String)

        case invalidCharacters(String)

        case invalidSubdivisionCode(String)
    }
}

extension ISO.`3166`.`2`.Subdivision.Error: Swift.Hashable {}
