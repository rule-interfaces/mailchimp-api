public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Audiences.Contacts.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(audienceId: String, contactId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Actions.Archive: HTTP.Interface {}

extension MailchimpContracts1.Audiences.Contacts.Actions.Archive.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/audiences"
        \.audienceId
        "contacts"
        \.contactId
        "actions/archive"
    }
}
