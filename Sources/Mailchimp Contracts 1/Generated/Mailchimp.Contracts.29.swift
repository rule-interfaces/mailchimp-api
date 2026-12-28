public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Campaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateResend: CreateResend.Interface, Sendable {
        public protocol Interface {
            func create(campaignId: String, _ request: MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create) async throws(Mailchimp.Failure) -> Mailchimp.Campaign
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.CreateResend: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Actions.CreateResend.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaigns"
        \.campaignId
        "actions/create-resend"
        HTTP.Body.json(MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create.self)
    }
}

extension MailchimpContracts1.Campaigns.Actions.CreateResend {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.Actions.CreateResend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shortcutType: MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create.ShortcutType?

        public init(shortcutType: MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create.ShortcutType? = nil) {
            self.shortcutType = shortcutType
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create.ShortcutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "to_non_openers": .toNonOpeners
            case "to_new_subscribers": .toNewSubscribers
            case "to_non_clickers": .toNonClickers
            case "to_non_purchasers": .toNonPurchasers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toNonOpeners: "to_non_openers"
        case .toNewSubscribers: "to_new_subscribers"
        case .toNonClickers: "to_non_clickers"
        case .toNonPurchasers: "to_non_purchasers"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.CreateResend.Request.Create {
    public enum ShortcutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toNonOpeners
        case toNewSubscribers
        case toNonClickers
        case toNonPurchasers
        case other(String)
    }
}
