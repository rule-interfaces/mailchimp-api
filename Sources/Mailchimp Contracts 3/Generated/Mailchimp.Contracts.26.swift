public import HTTP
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
    public struct Surveys: Surveys.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts3.Lists.Surveys.Actions { get }
            func get(listId: String) async throws(Mailchimp.Failure) -> JSON
            func create(listId: String, _ request: MailchimpContracts3.Lists.Surveys.Request.Create) async throws(Mailchimp.Failure) -> JSON
            func get(listId: String, surveyId: String) async throws(Mailchimp.Failure) -> JSON
            func update(listId: String, surveyId: String, _ request: MailchimpContracts3.Lists.Surveys.Request.Update) async throws(Mailchimp.Failure) -> JSON
            func delete(listId: String, surveyId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts3.Lists.Surveys: HTTP.Interface {}

extension MailchimpContracts3.Lists.Surveys.GetListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "surveys"
    }
}

extension MailchimpContracts3.Lists.Surveys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/lists"
        \.listId
        "surveys"
        HTTP.Body.json(MailchimpContracts3.Lists.Surveys.Request.Create.self)
    }
}

extension MailchimpContracts3.Lists.Surveys.GetListIdSurveyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
    }
}

extension MailchimpContracts3.Lists.Surveys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
        HTTP.Body.json(MailchimpContracts3.Lists.Surveys.Request.Update.self)
    }
}

extension MailchimpContracts3.Lists.Surveys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/lists"
        \.listId
        "surveys"
        \.surveyId
    }
}

extension MailchimpContracts3.Lists.Surveys {
    public enum Request {}
}

extension MailchimpContracts3.Lists.Surveys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var sections: [Mailchimp.SurveySectionRequest]?

        public init(title: String? = nil, sections: [Mailchimp.SurveySectionRequest]? = nil) {
            self.title = title
            self.sections = sections
        }
    }
}

extension MailchimpContracts3.Lists.Surveys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var isPipedToInbox: Bool?
        public var sections: [Mailchimp.SurveySectionRequest]?

        public init(title: String? = nil, isPipedToInbox: Bool? = nil, sections: [Mailchimp.SurveySectionRequest]? = nil) {
            self.title = title
            self.isPipedToInbox = isPipedToInbox
            self.sections = sections
        }
    }
}
