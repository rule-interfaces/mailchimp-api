public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Lists.Surveys.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateEmail: CreateEmail.Interface, Sendable {
        public protocol Interface {
            func create(listId: String, surveyId: String) async throws(Mailchimp.Failure) -> Mailchimp.Campaign
        }
    }
}

extension MailchimpContracts3.Lists.Surveys.Actions.CreateEmail: HTTP.Interface {}

extension MailchimpContracts3.Lists.Surveys.Actions.CreateEmail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
        "actions/create-email"
    }
}
