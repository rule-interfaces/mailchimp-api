public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts2.LandingPages.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unpublish: Unpublish.Interface, Sendable {
        public protocol Interface {
            func create(pageId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts2.LandingPages.Actions.Unpublish: HTTP.Interface {}

extension MailchimpContracts2.LandingPages.Actions.Unpublish.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/landing-pages"
        \.pageId
        "actions/unpublish"
    }
}
