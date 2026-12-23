import ISO_3166_2
import Testing

@Suite
struct `ISO.3166.2.Subdivision Tests` {
    @Test
    func `a subdivision code parses at its part's path`() throws {
        #expect(try ISO.`3166`.`2`.Subdivision("NL-NH").country == .nl)
    }
}
