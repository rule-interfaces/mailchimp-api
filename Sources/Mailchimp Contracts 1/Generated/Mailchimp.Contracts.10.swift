public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Segments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            var members: MailchimpContracts1.Segments.Snapshots.Members { get }
            func create(segmentId: String) async throws(Mailchimp.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MailchimpContracts1.Segments.Snapshots.Reply.Create>
            func get(segmentId: String, snapshotId: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Snapshots.Reply.Get
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots: HTTP.Interface {}

extension MailchimpContracts1.Segments.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/segments"
        \.segmentId
        "snapshots"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<MailchimpContracts1.Segments.Snapshots.Reply.Create.Codec>>, Mailchimp.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(MailchimpContracts1.Segments.Snapshots.Reply.Create.coder)), or: Mailchimp.Failure.refusal)
    }
}

extension MailchimpContracts1.Segments.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/segments"
        \.segmentId
        "snapshots"
        \.snapshotId
    }
}

extension MailchimpContracts1.Segments.Snapshots {
    public enum Reply {}
}

extension MailchimpContracts1.Segments.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MailchimpContracts1.Segments.Snapshots.Reply.Create.Status?

        public init(id: String? = nil, status: MailchimpContracts1.Segments.Snapshots.Reply.Create.Status? = nil) {
            self.id = id
            self.status = status
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MailchimpContracts1.Segments.Snapshots.Reply.Get.Status?

        public init(id: String? = nil, status: MailchimpContracts1.Segments.Snapshots.Reply.Get.Status? = nil) {
            self.id = id
            self.status = status
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case failed
        case canceled
        case other(String)
    }
}

extension MailchimpContracts1.Segments.Snapshots.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case failed
        case canceled
        case other(String)
    }
}
