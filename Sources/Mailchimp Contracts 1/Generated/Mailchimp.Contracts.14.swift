public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Automations.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(workflowId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Automations.Actions.Archive: HTTP.Interface {}

extension MailchimpContracts1.Automations.Actions.Archive.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/automations"
        \.workflowId
        "actions/archive"
    }
}
