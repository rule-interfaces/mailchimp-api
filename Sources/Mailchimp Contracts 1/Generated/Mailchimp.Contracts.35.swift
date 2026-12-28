public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Campaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(campaignId: String, _ request: MailchimpContracts1.Campaigns.Actions.Test.Request.Create) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Test: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Actions.Test.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaigns"
        \.campaignId
        "actions/test"
        HTTP.Body.json(MailchimpContracts1.Campaigns.Actions.Test.Request.Create.self)
    }
}

extension MailchimpContracts1.Campaigns.Actions.Test {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.Actions.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sendType: MailchimpContracts1.Campaigns.Actions.Test.Request.Create.SendType
        public var testEmails: [String]

        public init(sendType: MailchimpContracts1.Campaigns.Actions.Test.Request.Create.SendType, testEmails: [String]) {
            self.sendType = sendType
            self.testEmails = testEmails
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Test.Request.Create.SendType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "plaintext": .plaintext
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .plaintext: "plaintext"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Test.Request.Create {
    public enum SendType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case plaintext
        case other(String)
    }
}
