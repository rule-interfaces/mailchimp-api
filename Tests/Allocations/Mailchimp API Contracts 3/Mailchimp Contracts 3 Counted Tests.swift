#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `A request that names a member by email address`() {
            let address = Coder.Text<Email.Address>(text: "ada@example.com")
            Self.record("MailchimpContracts3.Lists.Segments.Members.Request.Create.init(emailAddress:)", expected: 0) {
                Benchmark.consume(MailchimpContracts3.Lists.Segments.Members.Request.Create(emailAddress: address))
            }
        }
    }
#endif
