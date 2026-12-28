import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Segments.Snapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                segmentId: String,
                snapshotId: String,
                _ query: MailchimpContracts1.Segments.Snapshots.Members.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply>
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members: HTTP.Interface {}

extension MailchimpContracts1.Segments.Snapshots.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/segments"
        \.segmentId
        "snapshots"
        \.snapshotId
        "members"
        HTTP.Query.form(MailchimpContracts1.Segments.Snapshots.Members.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply>>, Mailchimp.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply.coder), or: Mailchimp.Failure.refusal)
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members {
    public enum Request {}
}

extension MailchimpContracts1.Segments.Snapshots.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var count: Int64?
        public var limit: Int64?
        public var cursor: String?

        public init(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil, count: Int64? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.count = count
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members {
    public enum Reply {}
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links]?
        public var members: [MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Members]?
        public var nextCursor: String?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links]? = nil,
            members: [MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Members]? = nil,
            nextCursor: String? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.members = members
            self.nextCursor = nextCursor
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply {
    public enum ListReply: Hashable, Sendable {
        case ok(MailchimpContracts1.Segments.Snapshots.Members.Reply.List)
        case accepted
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            case "OPTIONS": .options
            case "HEAD": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .options: "OPTIONS"
        case .head: "HEAD"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case options
        case head
        case other(String)
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts1.Segments.Snapshots.Members.Reply.List.Links.Method? = nil,
            rel: String? = nil,
            schema: String? = nil,
            targetSchema: String? = nil
        ) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var contactId: String?

        public init(contactId: String? = nil) {
            self.contactId = contactId
        }
    }
}

extension MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply {
    static var coder: HTTP.Reply.Cases<MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(MailchimpContracts1.Segments.Snapshots.Members.Reply.List.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(MailchimpContracts1.Segments.Snapshots.Members.Reply.List.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
