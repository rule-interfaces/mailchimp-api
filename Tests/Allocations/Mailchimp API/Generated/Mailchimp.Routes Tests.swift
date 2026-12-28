#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailchimpContracts.API.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts.API.Get.route) }
        }
    }
#endif
