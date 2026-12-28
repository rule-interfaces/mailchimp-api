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

extension MailchimpContracts4.VerifiedDomains.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(
                domainName: String,
                _ request: MailchimpContracts4.VerifiedDomains.Actions.Verify.Request.Create
            ) async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify: HTTP.Interface {}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/verified-domains"
        \.domainName
        "actions/verify"
        HTTP.Body.json(MailchimpContracts4.VerifiedDomains.Actions.Verify.Request.Create.self)
    }
}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify {
    public enum Request {}
}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify {
    public enum Reply {}
}

extension MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authenticated: Bool?
        public var domain: String?
        public var isFreeEmailProvider: Bool?
        public var status: MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create.Status?
        public var verificationEmail: String?
        public var verificationSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verified: Bool?

        public init(
            authenticated: Bool? = nil,
            domain: String? = nil,
            isFreeEmailProvider: Bool? = nil,
            status: MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create.Status? = nil,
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

extension MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create.Status {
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

extension MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create {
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
