public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts2.LandingPages.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func create(pageId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.LandingPages.Actions.Publish: HTTP.Interface {}

extension MailchimpContracts2.LandingPages.Actions.Publish.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/landing-pages"
        \.pageId
        "actions/publish"
    }
}
