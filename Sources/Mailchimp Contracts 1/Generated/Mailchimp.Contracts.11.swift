public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Segments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(segmentId: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Count.Reply.Get
        }
    }
}

extension MailchimpContracts1.Segments.Count: HTTP.Interface {}

extension MailchimpContracts1.Segments.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/segments"
        \.segmentId
        "count"
    }
}

extension MailchimpContracts1.Segments.Count {
    public enum Reply {}
}

extension MailchimpContracts1.Segments.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}
