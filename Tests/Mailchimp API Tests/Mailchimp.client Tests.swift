#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Mailchimp_API
    import Mailchimp_API_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Mailchimp.client Tests` {}

    extension `Mailchimp.client Tests` {
        @Test
        func `the client sends a whole request to the key's data center, with the key as the bearer token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"email_address":"ada@example.com","status":"subscribed"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Mailchimp.client(key: "0123456789abcdef-us6", over: network)
            let member = try await Mailchimp.Path(Mailchimp.API(over: client)).list("57afe96172").member("f4cc1a2b").upsert(
                emailAddress: "ada@example.com",
                skipMergeValidation: true,
                statusIfNew: .subscribed
            )
            let request = try #require(asked.withLock { $0.first })

            #expect(member.emailAddress == "ada@example.com")
            #expect(request.method == .put)
            #expect(request.target.reference == "https://us6.api.mailchimp.com/3.0/lists/57afe96172/members/f4cc1a2b?skip_merge_validation=true")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer 0123456789abcdef-us6"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"email_address":"ada@example.com","status_if_new":"subscribed"}"#)
        }

        @Test(arguments: ["0123456789abcdef", "0123456789abcdef-", "key-us 6"])
        func `a key without a data center makes no client`(key: Swift::String) {
            #expect(throws: IETF.RFC.`9110`.Field.Error.self) {
                _ = try Mailchimp.client(key: .init(key), over: .answered { _ in HTTP.Router.Response(status: .ok) })
            }
        }
    }
#endif
