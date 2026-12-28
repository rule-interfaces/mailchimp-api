public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.Batch.Links]?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var erroredOperations: Int64?
        public var finishedOperations: Int64?
        public var id: String?
        public var responseBodyUrl: String?
        public var status: Mailchimp.Batch.Status?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalOperations: Int64?

        public init(
            links: [Mailchimp.Batch.Links]? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            erroredOperations: Int64? = nil,
            finishedOperations: Int64? = nil,
            id: String? = nil,
            responseBodyUrl: String? = nil,
            status: Mailchimp.Batch.Status? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalOperations: Int64? = nil
        ) {
            self.links = links
            self.completedAt = completedAt
            self.erroredOperations = erroredOperations
            self.finishedOperations = finishedOperations
            self.id = id
            self.responseBodyUrl = responseBodyUrl
            self.status = status
            self.submittedAt = submittedAt
            self.totalOperations = totalOperations
        }
    }
}

extension Mailchimp.Batch.Links.Method {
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

extension Mailchimp.Batch.Links {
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

extension Mailchimp.Batch.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "preprocessing": .preprocessing
            case "started": .started
            case "finalizing": .finalizing
            case "finished": .finished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .preprocessing: "preprocessing"
        case .started: "started"
        case .finalizing: "finalizing"
        case .finished: "finished"
        case .other(let value): value
        }
    }
}

extension Mailchimp.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.Batch.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.Batch.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.Batch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case preprocessing
        case started
        case finalizing
        case finished
        case other(String)
    }
}
