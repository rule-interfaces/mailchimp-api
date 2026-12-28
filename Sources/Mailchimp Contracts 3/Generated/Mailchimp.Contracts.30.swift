public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ping: Ping.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailchimp.Failure) -> MailchimpContracts3.Ping.Reply.Get
        }
    }
}

extension MailchimpContracts3.Ping: HTTP.Interface {}

extension MailchimpContracts3.Ping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/ping"
    }
}

extension MailchimpContracts3.Ping {
    public enum Reply {}
}

extension MailchimpContracts3.Ping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var healthStatus: String?

        public init(healthStatus: String? = nil) {
            self.healthStatus = healthStatus
        }
    }
}
