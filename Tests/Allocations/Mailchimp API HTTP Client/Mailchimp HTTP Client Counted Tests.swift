#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Mailchimp_API
    import Mailchimp_API_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with a token at an origin`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://us6.api.mailchimp.com")
            Self.record("Mailchimp.client(token:at:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Mailchimp.client(token: "token", at: origin, over: network))
                } catch {}
            }
        }
    }
#endif
