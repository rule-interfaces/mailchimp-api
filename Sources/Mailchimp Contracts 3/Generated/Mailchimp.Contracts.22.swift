public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Lists.Surveys.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func create(listId: String, surveyId: String) async throws(Mailchimp.Failure) -> JSON
        }
    }
}

extension MailchimpContracts3.Lists.Surveys.Actions.Publish: HTTP.Interface {}

extension MailchimpContracts3.Lists.Surveys.Actions.Publish.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
        "actions/publish"
    }
}
