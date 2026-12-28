public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Lists.Surveys.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replicate: Replicate.Interface, Sendable {
        public protocol Interface {
            func create(listId: String, surveyId: String, _ request: MailchimpContracts3.Lists.Surveys.Actions.Replicate.Request.Create) async throws(Mailchimp.Failure) -> JSON
        }
    }
}

extension MailchimpContracts3.Lists.Surveys.Actions.Replicate: HTTP.Interface {}

extension MailchimpContracts3.Lists.Surveys.Actions.Replicate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
        "actions/replicate"
        HTTP.Body.json(MailchimpContracts3.Lists.Surveys.Actions.Replicate.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Surveys.Actions.Replicate {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Surveys.Actions.Replicate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var listId: String?

        public init(title: String? = nil, listId: String? = nil) {
            self.title = title
            self.listId = listId
        }
    }
}
