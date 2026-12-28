public import Coder
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts4.SmsCampaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            func create(smsCampaignId: String, _ request: MailchimpContracts4.SmsCampaigns.Actions.Schedule.Request.Create) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Actions.Schedule: HTTP.Interface {}

extension MailchimpContracts4.SmsCampaigns.Actions.Schedule.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/sms-campaigns"
        \.smsCampaignId
        "actions/schedule"
        HTTP.Body.json(MailchimpContracts4.SmsCampaigns.Actions.Schedule.Request.Create.self)
    }
}

extension MailchimpContracts4.SmsCampaigns.Actions.Schedule {
    public enum Request {}
}

extension MailchimpContracts4.SmsCampaigns.Actions.Schedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.scheduleTime = scheduleTime
        }
    }
}
