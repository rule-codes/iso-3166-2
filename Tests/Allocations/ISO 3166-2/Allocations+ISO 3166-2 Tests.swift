#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_3166_1
    import ISO_3166_2
    import Testing

    extension Allocations {
        // WHY: set once and never mutated.
        nonisolated(unsafe) static let subdivision: ISO.`3166`.`2`.Subdivision? = {
            do { return try ISO.`3166`.`2`.Subdivision("nl-nh") } catch { return nil }
        }()

        @Test
        func `ISO 3166-2 Subdivision init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Subdivision.init(_:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`2`.Subdivision("nl-nh")) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Subdivision encode makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Subdivision.encode(to:)", expected: 0) {
                do { Benchmark.consume(try Self.subdivision.encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Subdivision decode makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Subdivision.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`2`.Subdivision(from: Allocations.Decoder(text: "nl-nh"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Territory init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Territory.init(_:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`2`.Territory("nl")) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Territory encode makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Territory.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`2`.Territory.country(.nl)).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Territory decode makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Territory.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`2`.Territory(from: Allocations.Decoder(text: "nl"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-2 Subdivision country makes no allocation`() {
            Self.record("ISO.`3166`.`2`.Subdivision.country", expected: 0) {
                Benchmark.consume(Self.subdivision?.country)
            }
        }

        @Test
        func `ISO 3166-2 Subdivision description makes at most one allocation`() {
            Self.record("ISO.`3166`.`2`.Subdivision.description", expected: 1) {
                Benchmark.consume(Self.subdivision?.description)
            }
        }
    }
#endif
