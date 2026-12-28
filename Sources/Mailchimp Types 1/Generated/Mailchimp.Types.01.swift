public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudiencesContact: Hashable, Sendable, JSON.Coded {
        public var audienceId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailChannel: Mailchimp.AudiencesContact.EmailChannel?
        public var id: String?
        public var language: Mailchimp.AudiencesContact.Language?
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mergeFields: JSON?
        public var smsChannel: Mailchimp.AudiencesContact.SmsChannel?
        public var source: Mailchimp.AudiencesContact.Source?
        public var status: Mailchimp.AudiencesContact.Status?
        public var tags: [String]?

        public init(
            audienceId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailChannel: Mailchimp.AudiencesContact.EmailChannel? = nil,
            id: String? = nil,
            language: Mailchimp.AudiencesContact.Language? = nil,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mergeFields: JSON? = nil,
            smsChannel: Mailchimp.AudiencesContact.SmsChannel? = nil,
            source: Mailchimp.AudiencesContact.Source? = nil,
            status: Mailchimp.AudiencesContact.Status? = nil,
            tags: [String]? = nil
        ) {
            self.audienceId = audienceId
            self.createdAt = createdAt
            self.emailChannel = emailChannel
            self.id = id
            self.language = language
            self.lastUpdatedAt = lastUpdatedAt
            self.mergeFields = mergeFields
            self.smsChannel = smsChannel
            self.source = source
            self.status = status
            self.tags = tags
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            case "nonsubscribed": .nonsubscribed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .unsubscribed: "unsubscribed"
        case .nonsubscribed: "nonsubscribed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case nonsubscribed
        case pending
        case other(String)
    }
}

extension Mailchimp.AudiencesContact.EmailChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consented": .consented
            case "denied": .denied
            case "confirmed": .confirmed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consented: "consented"
        case .denied: "denied"
        case .confirmed: "confirmed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel.MarketingConsent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consented
        case denied
        case confirmed
        case unknown
        case other(String)
    }
}

extension Mailchimp.AudiencesContact.EmailChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveSubscriptionStatus: Hashable, Sendable, JSON.Coded {
        public var value: Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus.Value?

        public init(value: Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus.Value? = nil) {
            self.value = value
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var source: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent.Source?
        public var status: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent.Status?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            source: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent.Source? = nil,
            status: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent.Status? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.source = source
            self.status = status
            self.capturedAt = capturedAt
        }
    }
}

extension Mailchimp.AudiencesContact.EmailChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Mailchimp.AudiencesContact.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en": .en
            case "ar": .ar
            case "af": .af
            case "be": .be
            case "bg": .bg
            case "ca": .ca
            case "zh": .zh
            case "zh_CN": .zhCn
            case "hr": .hr
            case "cs": .cs
            case "da": .da
            case "nl": .nl
            case "et": .et
            case "fa": .fa
            case "fi": .fi
            case "fr": .fr
            case "fr_CA": .frCa
            case "de": .de
            case "el": .el
            case "he": .he
            case "hi": .hi
            case "hu": .hu
            case "is": .`is`
            case "id": .id
            case "ga": .ga
            case "it": .it
            case "ja": .ja
            case "km": .km
            case "ko": .ko
            case "lv": .lv
            case "lt": .lt
            case "mt": .mt
            case "ms": .ms
            case "mk": .mk
            case "no": .no
            case "pl": .pl
            case "pt": .pt
            case "pt_PT": .ptPt
            case "ro": .ro
            case "ru": .ru
            case "sr": .sr
            case "sk": .sk
            case "sl": .sl
            case "es": .es
            case "es_ES": .esEs
            case "sw": .sw
            case "sv": .sv
            case "ta": .ta
            case "th": .th
            case "tr": .tr
            case "uk": .uk
            case "vi": .vi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "en"
        case .ar: "ar"
        case .af: "af"
        case .be: "be"
        case .bg: "bg"
        case .ca: "ca"
        case .zh: "zh"
        case .zhCn: "zh_CN"
        case .hr: "hr"
        case .cs: "cs"
        case .da: "da"
        case .nl: "nl"
        case .et: "et"
        case .fa: "fa"
        case .fi: "fi"
        case .fr: "fr"
        case .frCa: "fr_CA"
        case .de: "de"
        case .el: "el"
        case .he: "he"
        case .hi: "hi"
        case .hu: "hu"
        case .`is`: "is"
        case .id: "id"
        case .ga: "ga"
        case .it: "it"
        case .ja: "ja"
        case .km: "km"
        case .ko: "ko"
        case .lv: "lv"
        case .lt: "lt"
        case .mt: "mt"
        case .ms: "ms"
        case .mk: "mk"
        case .no: "no"
        case .pl: "pl"
        case .pt: "pt"
        case .ptPt: "pt_PT"
        case .ro: "ro"
        case .ru: "ru"
        case .sr: "sr"
        case .sk: "sk"
        case .sl: "sl"
        case .es: "es"
        case .esEs: "es_ES"
        case .sw: "sw"
        case .sv: "sv"
        case .ta: "ta"
        case .th: "th"
        case .tr: "tr"
        case .uk: "uk"
        case .vi: "vi"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            case "nonsubscribed": .nonsubscribed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .unsubscribed: "unsubscribed"
        case .nonsubscribed: "nonsubscribed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case nonsubscribed
        case pending
        case other(String)
    }
}

extension Mailchimp.AudiencesContact.SmsChannel.MarketingConsent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consented": .consented
            case "confirmed": .confirmed
            case "denied": .denied
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consented: "consented"
        case .confirmed: "confirmed"
        case .denied: "denied"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel.MarketingConsent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel.MarketingConsent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consented
        case confirmed
        case denied
        case unknown
        case other(String)
    }
}

extension Mailchimp.AudiencesContact.SmsChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveSubscriptionStatus: Hashable, Sendable, JSON.Coded {
        public var value: Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus.Value?

        public init(value: Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus.Value? = nil) {
            self.value = value
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketingConsent: Hashable, Sendable, JSON.Coded {
        public var source: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent.Source?
        public var status: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent.Status?
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            source: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent.Source? = nil,
            status: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent.Status? = nil,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.source = source
            self.status = status
            self.capturedAt = capturedAt
        }
    }
}

extension Mailchimp.AudiencesContact.SmsChannel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Mailchimp.AudiencesContact.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Mailchimp.AudiencesContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailChannel: Hashable, Sendable, JSON.Coded {
        public var effectiveSubscriptionStatus: Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus?
        public var email: String?
        public var hashedEmail: String?
        public var marketingConsent: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent?
        public var source: Mailchimp.AudiencesContact.EmailChannel.Source?

        public init(
            effectiveSubscriptionStatus: Mailchimp.AudiencesContact.EmailChannel.EffectiveSubscriptionStatus? = nil,
            email: String? = nil,
            hashedEmail: String? = nil,
            marketingConsent: Mailchimp.AudiencesContact.EmailChannel.MarketingConsent? = nil,
            source: Mailchimp.AudiencesContact.EmailChannel.Source? = nil
        ) {
            self.effectiveSubscriptionStatus = effectiveSubscriptionStatus
            self.email = email
            self.hashedEmail = hashedEmail
            self.marketingConsent = marketingConsent
            self.source = source
        }
    }
}

extension Mailchimp.AudiencesContact {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ar
        case af
        case be
        case bg
        case ca
        case zh
        case zhCn
        case hr
        case cs
        case da
        case nl
        case et
        case fa
        case fi
        case fr
        case frCa
        case de
        case el
        case he
        case hi
        case hu
        case `is`
        case id
        case ga
        case it
        case ja
        case km
        case ko
        case lv
        case lt
        case mt
        case ms
        case mk
        case no
        case pl
        case pt
        case ptPt
        case ro
        case ru
        case sr
        case sk
        case sl
        case es
        case esEs
        case sw
        case sv
        case ta
        case th
        case tr
        case uk
        case vi
        case other(String)
    }
}

extension Mailchimp.AudiencesContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsChannel: Hashable, Sendable, JSON.Coded {
        public var effectiveSubscriptionStatus: Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus?
        public var marketingConsent: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent?
        public var smsPhone: String?
        public var source: Mailchimp.AudiencesContact.SmsChannel.Source?
        public var hashedSmsPhone: String?

        public init(
            effectiveSubscriptionStatus: Mailchimp.AudiencesContact.SmsChannel.EffectiveSubscriptionStatus? = nil,
            marketingConsent: Mailchimp.AudiencesContact.SmsChannel.MarketingConsent? = nil,
            smsPhone: String? = nil,
            source: Mailchimp.AudiencesContact.SmsChannel.Source? = nil,
            hashedSmsPhone: String? = nil
        ) {
            self.effectiveSubscriptionStatus = effectiveSubscriptionStatus
            self.marketingConsent = marketingConsent
            self.smsPhone = smsPhone
            self.source = source
            self.hashedSmsPhone = hashedSmsPhone
        }
    }
}

extension Mailchimp.AudiencesContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Mailchimp.AudiencesContact {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
