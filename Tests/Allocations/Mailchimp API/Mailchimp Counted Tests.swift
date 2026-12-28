#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import Mailchimp_API
    import Testing

    extension Allocations {
        @Test(.timeLimit(.minutes(1)))
        func `A member added to a segment by email address`() async {
            let api = Mailchimp.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: [UInt8]("{}".utf8).map(Byte.init(bitPattern:))) })
            let members = Mailchimp.Path(api).list("list").segment("segment").members
            await Self.record("Mailchimp.Path.List.Segment.Members.create(emailAddress:)", expected: 30) {
                do throws(Mailchimp.Failure) {
                    Benchmark.consume(try await members.create(emailAddress: .init(text: "ada@example.com")))
                } catch {}
            }
        }
    }
#endif
