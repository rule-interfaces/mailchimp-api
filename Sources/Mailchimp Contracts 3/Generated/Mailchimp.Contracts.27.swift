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

extension MailchimpContracts3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagSearch: TagSearch.Interface, Sendable {
        public protocol Interface {
            func list(listId: String, _ query: MailchimpContracts3.Lists.TagSearch.Request.ListQuery) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.TagSearch.Reply.List
        }
    }
}

extension MailchimpContracts3.Lists.TagSearch: HTTP.Interface {}

extension MailchimpContracts3.Lists.TagSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "tag-search"
        HTTP.Query.form(MailchimpContracts3.Lists.TagSearch.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Lists.TagSearch {
    public enum Request {}
}

extension MailchimpContracts3.Lists.TagSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension MailchimpContracts3.Lists.TagSearch {
    public enum Reply {}
}

extension MailchimpContracts3.Lists.TagSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tags: [MailchimpContracts3.Lists.TagSearch.Reply.List.Tags]?
        public var totalItems: Int64?

        public init(tags: [MailchimpContracts3.Lists.TagSearch.Reply.List.Tags]? = nil, totalItems: Int64? = nil) {
            self.tags = tags
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Lists.TagSearch.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
