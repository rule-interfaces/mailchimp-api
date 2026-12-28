public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trigger: Trigger.Interface, Sendable {
        public protocol Interface {
            func create(journeyId: Int64, stepId: Int64, _ request: MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Request.Create) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger: HTTP.Interface {}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/customer-journeys/journeys"
        \.journeyId
        "steps"
        \.stepId
        "actions/trigger"
        HTTP.Body.json(MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Request.Create.self)
    }
}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger {
    public enum Request {}
}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String

        public init(emailAddress: String) {
            self.emailAddress = emailAddress
        }
    }
}
