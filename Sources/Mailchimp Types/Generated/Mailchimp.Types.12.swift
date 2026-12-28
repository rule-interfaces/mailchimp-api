public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveyQuestionReport: Hashable, Sendable, JSON.Coded {
        public var averageRating: Double?
        public var contactCounts: Mailchimp.SurveyQuestionReport.ContactCounts?
        public var hasOther: Bool?
        public var id: String?
        public var isRequired: Bool?
        public var mergeField: Mailchimp.SurveyQuestionReport.MergeField?
        public var options: [Mailchimp.SurveyQuestionReport.Options]?
        public var otherLabel: String?
        public var placeholderLabel: String?
        public var query: String?
        public var rangeHighLabel: String?
        public var rangeLowLabel: String?
        public var subscribeCheckboxEnabled: Bool?
        public var subscribeCheckboxLabel: String?
        public var surveyId: String?
        public var totalResponses: Int64?
        public var type: Mailchimp.SurveyQuestionReport.TypeValue?

        public init(
            averageRating: Double? = nil,
            contactCounts: Mailchimp.SurveyQuestionReport.ContactCounts? = nil,
            hasOther: Bool? = nil,
            id: String? = nil,
            isRequired: Bool? = nil,
            mergeField: Mailchimp.SurveyQuestionReport.MergeField? = nil,
            options: [Mailchimp.SurveyQuestionReport.Options]? = nil,
            otherLabel: String? = nil,
            placeholderLabel: String? = nil,
            query: String? = nil,
            rangeHighLabel: String? = nil,
            rangeLowLabel: String? = nil,
            subscribeCheckboxEnabled: Bool? = nil,
            subscribeCheckboxLabel: String? = nil,
            surveyId: String? = nil,
            totalResponses: Int64? = nil,
            type: Mailchimp.SurveyQuestionReport.TypeValue? = nil
        ) {
            self.averageRating = averageRating
            self.contactCounts = contactCounts
            self.hasOther = hasOther
            self.id = id
            self.isRequired = isRequired
            self.mergeField = mergeField
            self.options = options
            self.otherLabel = otherLabel
            self.placeholderLabel = placeholderLabel
            self.query = query
            self.rangeHighLabel = rangeHighLabel
            self.rangeLowLabel = rangeLowLabel
            self.subscribeCheckboxEnabled = subscribeCheckboxEnabled
            self.subscribeCheckboxLabel = subscribeCheckboxLabel
            self.surveyId = surveyId
            self.totalResponses = totalResponses
            self.type = type
        }
    }
}

extension Mailchimp.SurveyQuestionReport.MergeField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "address": .address
            case "phone": .phone
            case "date": .date
            case "url": .url
            case "imageurl": .imageurl
            case "radio": .radio
            case "dropdown": .dropdown
            case "birthday": .birthday
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .address: "address"
        case .phone: "phone"
        case .date: "date"
        case .url: "url"
        case .imageurl: "imageurl"
        case .radio: "radio"
        case .dropdown: "dropdown"
        case .birthday: "birthday"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SurveyQuestionReport.MergeField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case address
        case phone
        case date
        case url
        case imageurl
        case radio
        case dropdown
        case birthday
        case zip
        case other(String)
    }
}

extension Mailchimp.SurveyQuestionReport.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pickOne": .pickOne
            case "pickMany": .pickMany
            case "range": .range
            case "text": .text
            case "email": .email
            case "contactInformation": .contactInformation
            case "dropdown": .dropdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickOne: "pickOne"
        case .pickMany: "pickMany"
        case .range: "range"
        case .text: "text"
        case .email: "email"
        case .contactInformation: "contactInformation"
        case .dropdown: "dropdown"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SurveyQuestionReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactCounts: Hashable, Sendable, JSON.Coded {
        public var known: Int64?
        public var new: Int64?
        public var unknown: Int64?

        public init(known: Int64? = nil, new: Int64? = nil, unknown: Int64? = nil) {
            self.known = known
            self.new = new
            self.unknown = unknown
        }
    }
}

extension Mailchimp.SurveyQuestionReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeField: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var label: String?
        public var type: Mailchimp.SurveyQuestionReport.MergeField.TypeValue?

        public init(id: Int64? = nil, label: String? = nil, type: Mailchimp.SurveyQuestionReport.MergeField.TypeValue? = nil) {
            self.id = id
            self.label = label
            self.type = type
        }
    }
}

extension Mailchimp.SurveyQuestionReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var id: String?
        public var label: String?

        public init(count: Int64? = nil, id: String? = nil, label: String? = nil) {
            self.count = count
            self.id = id
            self.label = label
        }
    }
}

extension Mailchimp.SurveyQuestionReport {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickOne
        case pickMany
        case range
        case text
        case email
        case contactInformation
        case dropdown
        case other(String)
    }
}
