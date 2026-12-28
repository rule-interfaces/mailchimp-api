public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts4.SmsCampaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(smsCampaignId: String, _ query: MailchimpContracts4.SmsCampaigns.Content.Request.GetQuery) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaignContent
            func replace(smsCampaignId: String, _ request: MailchimpContracts4.SmsCampaigns.Content.Request.Replace) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaignContent
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Content: HTTP.Interface {}

extension MailchimpContracts4.SmsCampaigns.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/sms-campaigns"
        \.smsCampaignId
        "content"
        HTTP.Query.form(MailchimpContracts4.SmsCampaigns.Content.Request.GetQuery.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Content.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "3.0/sms-campaigns"
        \.smsCampaignId
        "content"
        HTTP.Body.json(MailchimpContracts4.SmsCampaigns.Content.Request.Replace.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Content {
    public enum Request {}
}

extension MailchimpContracts4.SmsCampaigns.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageBody: String
        public var media: [MailchimpContracts4.SmsCampaigns.Content.Request.Replace.Media]?

        public init(messageBody: String, media: [MailchimpContracts4.SmsCampaigns.Content.Request.Replace.Media]? = nil) {
            self.messageBody = messageBody
            self.media = media
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Content.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
