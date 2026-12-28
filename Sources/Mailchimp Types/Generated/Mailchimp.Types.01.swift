public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentDefinition: Hashable, Sendable, JSON.Coded {
        public var conditions: [JSON]
        public var match: Mailchimp.SegmentDefinition.Match
        public var contacts: Mailchimp.SegmentDefinition.Contacts?
        public var extra: JSON?
        public var field: String?
        public var filters: [JSON]?
        public var location: Mailchimp.SegmentDefinition.Location?
        public var op: String?
        public var schemaVersion: Int64?
        public var value: JSON?
        public var valueOp: Mailchimp.SegmentDefinition.ValueOp?

        public init(
            conditions: [JSON],
            match: Mailchimp.SegmentDefinition.Match,
            contacts: Mailchimp.SegmentDefinition.Contacts? = nil,
            extra: JSON? = nil,
            field: String? = nil,
            filters: [JSON]? = nil,
            location: Mailchimp.SegmentDefinition.Location? = nil,
            op: String? = nil,
            schemaVersion: Int64? = nil,
            value: JSON? = nil,
            valueOp: Mailchimp.SegmentDefinition.ValueOp? = nil
        ) {
            self.conditions = conditions
            self.match = match
            self.contacts = contacts
            self.extra = extra
            self.field = field
            self.filters = filters
            self.location = location
            self.op = op
            self.schemaVersion = schemaVersion
            self.value = value
            self.valueOp = valueOp
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Email.Marketing.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "confirmed": .confirmed
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .confirmed: "confirmed"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Email.Marketing {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case confirmed
        case denied
        case other(String)
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Email {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Marketing: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool
        public var consent: Mailchimp.SegmentDefinition.Contacts.Email.Marketing.Consent?
        public var reason: String?

        public init(sendable: Bool, consent: Mailchimp.SegmentDefinition.Contacts.Email.Marketing.Consent? = nil, reason: String? = nil) {
            self.sendable = sendable
            self.consent = consent
            self.reason = reason
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Email {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactional: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool

        public init(sendable: Bool) {
            self.sendable = sendable
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Sms.Marketing.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "confirmed": .confirmed
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .confirmed: "confirmed"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Sms.Marketing {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case confirmed
        case denied
        case other(String)
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Sms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Marketing: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool
        public var consent: Mailchimp.SegmentDefinition.Contacts.Sms.Marketing.Consent?
        public var reason: String?

        public init(sendable: Bool, consent: Mailchimp.SegmentDefinition.Contacts.Sms.Marketing.Consent? = nil, reason: String? = nil) {
            self.sendable = sendable
            self.consent = consent
            self.reason = reason
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Sms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactional: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool

        public init(sendable: Bool) {
            self.sendable = sendable
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "confirmed": .confirmed
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .confirmed: "confirmed"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case confirmed
        case denied
        case other(String)
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Whatsapp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Marketing: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool
        public var consent: Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing.Consent?
        public var reason: String?

        public init(sendable: Bool, consent: Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing.Consent? = nil, reason: String? = nil) {
            self.sendable = sendable
            self.consent = consent
            self.reason = reason
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts.Whatsapp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactional: Hashable, Sendable, JSON.Coded {
        public var sendable: Bool

        public init(sendable: Bool) {
            self.sendable = sendable
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var marketing: [Mailchimp.SegmentDefinition.Contacts.Email.Marketing]?
        public var transactional: [Mailchimp.SegmentDefinition.Contacts.Email.Transactional]?

        public init(marketing: [Mailchimp.SegmentDefinition.Contacts.Email.Marketing]? = nil, transactional: [Mailchimp.SegmentDefinition.Contacts.Email.Transactional]? = nil) {
            self.marketing = marketing
            self.transactional = transactional
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        public var marketing: [Mailchimp.SegmentDefinition.Contacts.Sms.Marketing]?
        public var transactional: [Mailchimp.SegmentDefinition.Contacts.Sms.Transactional]?

        public init(marketing: [Mailchimp.SegmentDefinition.Contacts.Sms.Marketing]? = nil, transactional: [Mailchimp.SegmentDefinition.Contacts.Sms.Transactional]? = nil) {
            self.marketing = marketing
            self.transactional = transactional
        }
    }
}

extension Mailchimp.SegmentDefinition.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Whatsapp: Hashable, Sendable, JSON.Coded {
        public var marketing: [Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing]?
        public var transactional: [Mailchimp.SegmentDefinition.Contacts.Whatsapp.Transactional]?

        public init(marketing: [Mailchimp.SegmentDefinition.Contacts.Whatsapp.Marketing]? = nil, transactional: [Mailchimp.SegmentDefinition.Contacts.Whatsapp.Transactional]? = nil) {
            self.marketing = marketing
            self.transactional = transactional
        }
    }
}

extension Mailchimp.SegmentDefinition.Match {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SegmentDefinition.ValueOp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SegmentDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var email: Mailchimp.SegmentDefinition.Contacts.Email?
        public var sms: Mailchimp.SegmentDefinition.Contacts.Sms?
        public var whatsapp: Mailchimp.SegmentDefinition.Contacts.Whatsapp?

        public init(email: Mailchimp.SegmentDefinition.Contacts.Email? = nil, sms: Mailchimp.SegmentDefinition.Contacts.Sms? = nil, whatsapp: Mailchimp.SegmentDefinition.Contacts.Whatsapp? = nil) {
            self.email = email
            self.sms = sms
            self.whatsapp = whatsapp
        }
    }
}

extension Mailchimp.SegmentDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryCode: String?
        public var lat: Double?
        public var lng: Double?
        public var region: String?

        public init(city: String? = nil, countryCode: String? = nil, lat: Double? = nil, lng: Double? = nil, region: String? = nil) {
            self.city = city
            self.countryCode = countryCode
            self.lat = lat
            self.lng = lng
            self.region = region
        }
    }
}

extension Mailchimp.SegmentDefinition {
    public enum Match: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case other(String)
    }
}

extension Mailchimp.SegmentDefinition {
    public enum ValueOp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
