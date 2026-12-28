public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GalleryFile: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.GalleryFile.Links]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var folderId: Int64?
        public var fullSizeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var height: Int64?
        public var id: Int64?
        public var name: String?
        public var size: Int64?
        public var thumbnailUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: Mailchimp.GalleryFile.TypeValue?
        public var width: Int64?

        public init(
            links: [Mailchimp.GalleryFile.Links]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            folderId: Int64? = nil,
            fullSizeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            height: Int64? = nil,
            id: Int64? = nil,
            name: String? = nil,
            size: Int64? = nil,
            thumbnailUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: Mailchimp.GalleryFile.TypeValue? = nil,
            width: Int64? = nil
        ) {
            self.links = links
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.folderId = folderId
            self.fullSizeUrl = fullSizeUrl
            self.height = height
            self.id = id
            self.name = name
            self.size = size
            self.thumbnailUrl = thumbnailUrl
            self.type = type
            self.width = width
        }
    }
}

extension Mailchimp.GalleryFile.Links.Method {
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

extension Mailchimp.GalleryFile.Links {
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

extension Mailchimp.GalleryFile.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image": .image
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .image: "image"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension Mailchimp.GalleryFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.GalleryFile.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.GalleryFile.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.GalleryFile {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case image
        case file
        case other(String)
    }
}
