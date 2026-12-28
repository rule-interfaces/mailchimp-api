public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Lists.Members.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeletePermanent: DeletePermanent.Interface, Sendable {
        public protocol Interface {
            func create(listId: String, subscriberHash: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Members.Actions.DeletePermanent: HTTP.Interface {}

extension MailchimpContracts3.Lists.Members.Actions.DeletePermanent.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "members"
        \.subscriberHash
        "actions/delete-permanent"
    }
}
