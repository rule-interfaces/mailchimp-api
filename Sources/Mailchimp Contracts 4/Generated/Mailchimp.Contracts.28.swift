public import Coder
public import HTTP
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

extension MailchimpContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifiedDomains: VerifiedDomains.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts4.VerifiedDomains.Actions { get }
            func list() async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.List
            func create(_ request: MailchimpContracts4.VerifiedDomains.Request.Create) async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.Create
            func get(domainName: String) async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.Get
            func delete(domainName: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.VerifiedDomains: HTTP.Interface {}

extension MailchimpContracts4.VerifiedDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/verified-domains"
    }
}

extension MailchimpContracts4.VerifiedDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/verified-domains"
        HTTP.Body.json(MailchimpContracts4.VerifiedDomains.Request.Create.self)
    }
}

extension MailchimpContracts4.VerifiedDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3.0/verified-domains"
        \.domainName
    }
}

extension MailchimpContracts4.VerifiedDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3.0/verified-domains"
        \.domainName
    }
}

extension MailchimpContracts4.VerifiedDomains {
    public enum Request {}
}

extension MailchimpContracts4.VerifiedDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var verificationEmail: String

        public init(verificationEmail: String) {
            self.verificationEmail = verificationEmail
        }
    }
}

extension MailchimpContracts4.VerifiedDomains {
    public enum Reply {}
}

extension MailchimpContracts4.VerifiedDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var domains: [MailchimpContracts4.VerifiedDomains.Reply.List.Domains]?
        public var totalItems: Int64?

        public init(domains: [MailchimpContracts4.VerifiedDomains.Reply.List.Domains]? = nil, totalItems: Int64? = nil) {
            self.domains = domains
            self.totalItems = totalItems
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authenticated: Bool?
        public var domain: String?
        public var isFreeEmailProvider: Bool?
        public var status: MailchimpContracts4.VerifiedDomains.Reply.Create.Status?
        public var verificationEmail: String?
        public var verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verified: Bool?

        public init(
            authenticated: Bool? = nil,
            domain: String? = nil,
            isFreeEmailProvider: Bool? = nil,
            status: MailchimpContracts4.VerifiedDomains.Reply.Create.Status? = nil,
            verificationEmail: String? = nil,
            verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verified: Bool? = nil
        ) {
            self.authenticated = authenticated
            self.domain = domain
            self.isFreeEmailProvider = isFreeEmailProvider
            self.status = status
            self.verificationEmail = verificationEmail
            self.verificationSent = verificationSent
            self.verified = verified
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var authenticated: Bool?
        public var domain: String?
        public var isFreeEmailProvider: Bool?
        public var status: MailchimpContracts4.VerifiedDomains.Reply.Get.Status?
        public var verificationEmail: String?
        public var verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verified: Bool?

        public init(
            authenticated: Bool? = nil,
            domain: String? = nil,
            isFreeEmailProvider: Bool? = nil,
            status: MailchimpContracts4.VerifiedDomains.Reply.Get.Status? = nil,
            verificationEmail: String? = nil,
            verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verified: Bool? = nil
        ) {
            self.authenticated = authenticated
            self.domain = domain
            self.isFreeEmailProvider = isFreeEmailProvider
            self.status = status
            self.verificationEmail = verificationEmail
            self.verificationSent = verificationSent
            self.verified = verified
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.List.Domains.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_IN_PROGRESS": .verificationInProgress
            case "VERIFIED": .verified
            case "EXPIRED": .expired
            case "ERROR": .error
            case "AUTHENTICATION_IN_PROGRESS": .authenticationInProgress
            case "AUTHENTICATION_ERROR": .authenticationError
            case "AUTHENTICATED": .authenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationInProgress: "VERIFICATION_IN_PROGRESS"
        case .verified: "VERIFIED"
        case .expired: "EXPIRED"
        case .error: "ERROR"
        case .authenticationInProgress: "AUTHENTICATION_IN_PROGRESS"
        case .authenticationError: "AUTHENTICATION_ERROR"
        case .authenticated: "AUTHENTICATED"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.List.Domains {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationInProgress
        case verified
        case expired
        case error
        case authenticationInProgress
        case authenticationError
        case authenticated
        case other(String)
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var authenticated: Bool?
        public var domain: String?
        public var isFreeEmailProvider: Bool?
        public var status: MailchimpContracts4.VerifiedDomains.Reply.List.Domains.Status?
        public var verificationEmail: String?
        public var verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verified: Bool?

        public init(
            authenticated: Bool? = nil,
            domain: String? = nil,
            isFreeEmailProvider: Bool? = nil,
            status: MailchimpContracts4.VerifiedDomains.Reply.List.Domains.Status? = nil,
            verificationEmail: String? = nil,
            verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verified: Bool? = nil
        ) {
            self.authenticated = authenticated
            self.domain = domain
            self.isFreeEmailProvider = isFreeEmailProvider
            self.status = status
            self.verificationEmail = verificationEmail
            self.verificationSent = verificationSent
            self.verified = verified
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_IN_PROGRESS": .verificationInProgress
            case "VERIFIED": .verified
            case "EXPIRED": .expired
            case "ERROR": .error
            case "AUTHENTICATION_IN_PROGRESS": .authenticationInProgress
            case "AUTHENTICATION_ERROR": .authenticationError
            case "AUTHENTICATED": .authenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationInProgress: "VERIFICATION_IN_PROGRESS"
        case .verified: "VERIFIED"
        case .expired: "EXPIRED"
        case .error: "ERROR"
        case .authenticationInProgress: "AUTHENTICATION_IN_PROGRESS"
        case .authenticationError: "AUTHENTICATION_ERROR"
        case .authenticated: "AUTHENTICATED"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationInProgress
        case verified
        case expired
        case error
        case authenticationInProgress
        case authenticationError
        case authenticated
        case other(String)
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_IN_PROGRESS": .verificationInProgress
            case "VERIFIED": .verified
            case "EXPIRED": .expired
            case "ERROR": .error
            case "AUTHENTICATION_IN_PROGRESS": .authenticationInProgress
            case "AUTHENTICATION_ERROR": .authenticationError
            case "AUTHENTICATED": .authenticated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationInProgress: "VERIFICATION_IN_PROGRESS"
        case .verified: "VERIFIED"
        case .expired: "EXPIRED"
        case .error: "ERROR"
        case .authenticationInProgress: "AUTHENTICATION_IN_PROGRESS"
        case .authenticationError: "AUTHENTICATION_ERROR"
        case .authenticated: "AUTHENTICATED"
        case .other(let value): value
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationInProgress
        case verified
        case expired
        case error
        case authenticationInProgress
        case authenticationError
        case authenticated
        case other(String)
    }
}
