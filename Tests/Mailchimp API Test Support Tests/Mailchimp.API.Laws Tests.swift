import Mailchimp_API
import Mailchimp_API_Test_Support
import Testing

@Suite struct `Mailchimp.API.Laws Tests` {}

extension `Mailchimp.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Mailchimp.API.Call = .lists(.members(.delete(.init(listId: "57afe96172", subscriberHash: "f4cc1a2b"))))
        let api = Mailchimp.API(sending: { request in
            guard request.target.reference == "/3.0/lists/57afe96172/members/f4cc1a2b" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .noContent)
        })

        #expect(try Mailchimp.API.router.request(for: call).target.reference == "/3.0/lists/57afe96172/members/f4cc1a2b")
        #expect(try Mailchimp.API.Laws.reads(call))
        try await Mailchimp.Path(api).list("57afe96172").member("f4cc1a2b").delete()
    }
}
