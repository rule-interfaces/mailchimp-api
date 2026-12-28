#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Mailchimp_API_Types_1
    import Testing

    extension Allocations {
        @Test
        func `A choice read from a stream of JSON`() {
            let alternatives = Mailchimp.Alternatives<Bool>(read: { _ in true }, write: { _ throws(JSON.Error) in try JSON.coder.parse("true") })
            let bytes: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Mailchimp.Alternatives.parse(_:)", expected: 0) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(&events))
                } catch {}
            }
        }

        @Test
        func `The shape of a joined list`() {
            let fields = Mailchimp.Joined<String>.fields
            Self.record("Mailchimp.Joined.Fields.shape", expected: 10) {
                Benchmark.consume(fields.shape)
            }
        }
    }
#endif
