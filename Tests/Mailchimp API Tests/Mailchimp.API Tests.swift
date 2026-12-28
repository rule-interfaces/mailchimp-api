import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Mailchimp_API
import Testing

@Suite struct `Mailchimp.API Tests` {}

extension `Mailchimp.API Tests` {
    private static func api(_ status: IETF.RFC.`9110`.Status, _ reply: Swift::String) -> Mailchimp.API {
        Mailchimp.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: reply.utf8.map(Byte.init(bitPattern:))) })
    }

    @Test
    func `the example of the health check is read`() async throws {
        let ping = try await Mailchimp.Path(Self.api(.ok, #"{"health_status":"Everything's Chimpy!"}"#)).ping.get()

        #expect(ping.healthStatus == "Everything's Chimpy!")
    }

    @Test
    func `a refusal gives the title, the detail and the instance of the problem`() async {
        let api = Self.api(
            .notFound,
            #"{"type":"https://mailchimp.com/developer/marketing/docs/errors/","title":"Resource Not Found","status":404,"detail":"The requested resource could not be found.","instance":"995c5cb0-3280-4a6e-808b-3b096d0bb219"}"#
        )
        await #expect(
            throws: Mailchimp.Failure.refused(
                .notFound,
                title: "Resource Not Found",
                detail: "The requested resource could not be found.",
                instance: "995c5cb0-3280-4a6e-808b-3b096d0bb219"
            )
        ) {
            _ = try await Mailchimp.Path(api).ping.get()
        }
    }
}
