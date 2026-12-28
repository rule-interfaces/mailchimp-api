public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts3.Reporting.Surveys.Questions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Answers: Answers.Interface, Sendable {
        public protocol Interface {
            func list(
                surveyId: String,
                questionId: String,
                _ query: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery
            ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers: HTTP.Interface {}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/reporting/surveys"
        \.surveyId
        "questions"
        \.questionId
        "answers"
        HTTP.Query.form(MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery.self)
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers {
    public enum Request {}
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Mailchimp.Joined<String>?
        public var excludeFields: Mailchimp.Joined<String>?
        public var respondentFamiliarityIs: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery.RespondentFamiliarityIs?

        public init(
            fields: Mailchimp.Joined<String>? = nil,
            excludeFields: Mailchimp.Joined<String>? = nil,
            respondentFamiliarityIs: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery.RespondentFamiliarityIs? = nil
        ) {
            self.fields = fields
            self.excludeFields = excludeFields
            self.respondentFamiliarityIs = respondentFamiliarityIs
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers {
    public enum Reply {}
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links]?
        public var answers: [MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers]?
        public var totalItems: Int64?

        public init(
            links: [MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links]? = nil,
            answers: [MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers]? = nil,
            totalItems: Int64? = nil
        ) {
            self.links = links
            self.answers = answers
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery.RespondentFamiliarityIs {
    public var description: String { rawValue }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery {
    public enum RespondentFamiliarityIs: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case known
        case unknown
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links.Method {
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

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links {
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

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Subscribed": .subscribed
            case "Unsubscribed": .unsubscribed
            case "Non-Subscribed": .nonSubscribed
            case "Cleaned": .cleaned
            case "Archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "Subscribed"
        case .unsubscribed: "Unsubscribed"
        case .nonSubscribed: "Non-Subscribed"
        case .cleaned: "Cleaned"
        case .archived: "Archived"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case nonSubscribed
        case cleaned
        case archived
        case other(String)
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var avatarUrl: String?
        public var consentsToOneToOneMessaging: Bool?
        public var contactId: String?
        public var email: String?
        public var emailId: String?
        public var fullName: String?
        public var phone: String?
        public var status: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact.Status?

        public init(
            avatarUrl: String? = nil,
            consentsToOneToOneMessaging: Bool? = nil,
            contactId: String? = nil,
            email: String? = nil,
            emailId: String? = nil,
            fullName: String? = nil,
            phone: String? = nil,
            status: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact.Status? = nil
        ) {
            self.avatarUrl = avatarUrl
            self.consentsToOneToOneMessaging = consentsToOneToOneMessaging
            self.contactId = contactId
            self.email = email
            self.emailId = emailId
            self.fullName = fullName
            self.phone = phone
            self.status = status
        }
    }
}

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(
            href: String? = nil,
            method: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Links.Method? = nil,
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

extension MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Answers: Hashable, Sendable, JSON.Coded {
        public var contact: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact?
        public var id: String?
        public var isNewContact: Bool?
        public var responseId: String?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(
            contact: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List.Answers.Contact? = nil,
            id: String? = nil,
            isNewContact: Bool? = nil,
            responseId: String? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: String? = nil
        ) {
            self.contact = contact
            self.id = id
            self.isNewContact = isNewContact
            self.responseId = responseId
            self.submittedAt = submittedAt
            self.value = value
        }
    }
}
