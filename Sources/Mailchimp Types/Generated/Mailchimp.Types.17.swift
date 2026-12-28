public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateInstance: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.TemplateInstance.Links]?
        public var active: Bool?
        public var category: String?
        public var contentType: Mailchimp.TemplateInstance.ContentType?
        public var createdBy: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateEdited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dragAndDrop: Bool?
        public var editedBy: String?
        public var folderId: String?
        public var id: Int64?
        public var name: String?
        public var responsive: Bool?
        public var shareUrl: String?
        public var thumbnail: String?
        public var type: String?

        public init(
            links: [Mailchimp.TemplateInstance.Links]? = nil,
            active: Bool? = nil,
            category: String? = nil,
            contentType: Mailchimp.TemplateInstance.ContentType? = nil,
            createdBy: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEdited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dragAndDrop: Bool? = nil,
            editedBy: String? = nil,
            folderId: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            responsive: Bool? = nil,
            shareUrl: String? = nil,
            thumbnail: String? = nil,
            type: String? = nil
        ) {
            self.links = links
            self.active = active
            self.category = category
            self.contentType = contentType
            self.createdBy = createdBy
            self.dateCreated = dateCreated
            self.dateEdited = dateEdited
            self.dragAndDrop = dragAndDrop
            self.editedBy = editedBy
            self.folderId = folderId
            self.id = id
            self.name = name
            self.responsive = responsive
            self.shareUrl = shareUrl
            self.thumbnail = thumbnail
            self.type = type
        }
    }
}

extension Mailchimp.TemplateInstance.Links.Method {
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

extension Mailchimp.TemplateInstance.Links {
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

extension Mailchimp.TemplateInstance.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "template": .template
            case "multichannel": .multichannel
            case "html": .html
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .template: "template"
        case .multichannel: "multichannel"
        case .html: "html"
        case .other(let value): value
        }
    }
}

extension Mailchimp.TemplateInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.TemplateInstance.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.TemplateInstance.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.TemplateInstance {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case template
        case multichannel
        case html
        case other(String)
    }
}
