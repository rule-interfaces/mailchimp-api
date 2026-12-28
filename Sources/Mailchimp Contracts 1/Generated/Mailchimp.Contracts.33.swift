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

extension MailchimpContracts1.Campaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            func create(campaignId: String, _ request: MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Schedule: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Actions.Schedule.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaigns"
        \.campaignId
        "actions/schedule"
        HTTP.Body.json(MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create.self)
    }
}

extension MailchimpContracts1.Campaigns.Actions.Schedule {
    public enum Request {}
}

extension MailchimpContracts1.Campaigns.Actions.Schedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var batchDelivery: MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create.BatchDelivery?
        public var timewarp: Bool?

        public init(
            scheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            batchDelivery: MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create.BatchDelivery? = nil,
            timewarp: Bool? = nil
        ) {
            self.scheduleTime = scheduleTime
            self.batchDelivery = batchDelivery
            self.timewarp = timewarp
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Schedule.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDelivery: Hashable, Sendable, JSON.Coded {
        public var batchCount: Int64
        public var batchDelay: Int64

        public init(batchCount: Int64, batchDelay: Int64) {
            self.batchCount = batchCount
            self.batchDelay = batchDelay
        }
    }
}
