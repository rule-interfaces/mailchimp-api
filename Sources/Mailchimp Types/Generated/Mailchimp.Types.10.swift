public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SurveySectionRequest: Hashable, Sendable, JSON.Coded {
        public var type: Mailchimp.SurveySectionRequest.TypeValue
        public var id: String?
        public var text: String?
        public var options: JSON?
        public var question: Mailchimp.SurveySectionRequest.Question?

        public init(type: Mailchimp.SurveySectionRequest.TypeValue, id: String? = nil, text: String? = nil, options: JSON? = nil, question: Mailchimp.SurveySectionRequest.Question? = nil) {
            self.type = type
            self.id = id
            self.text = text
            self.options = options
            self.question = question
        }
    }
}

extension Mailchimp.SurveySectionRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "introduction": .introduction
            case "context": .context
            case "question": .question
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .introduction: "introduction"
        case .context: "context"
        case .question: "question"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SurveySectionRequest.Question.TypeValue {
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

extension Mailchimp.SurveySectionRequest.Question {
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

extension Mailchimp.SurveySectionRequest.Question {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}

extension Mailchimp.SurveySectionRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case introduction
        case context
        case question
        case other(String)
    }
}

extension Mailchimp.SurveySectionRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Question: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var type: Mailchimp.SurveySectionRequest.Question.TypeValue
        public var id: String?
        public var isRequired: Bool?
        public var hasOther: Bool?
        public var otherLabel: String?
        public var rangeLowLabel: String?
        public var rangeHighLabel: String?
        public var rangeLowValue: Int64?
        public var rangeHighValue: Int64?
        public var rangePresentation: String?
        public var placeholderLabel: String?
        public var subscribeCheckboxEnabled: Bool?
        public var subscribeCheckboxLabel: String?
        public var shouldAutoTag: Bool?
        public var options: [Mailchimp.SurveySectionRequest.Question.Options]?
        public var mergeField: JSON?

        public init(
            query: String,
            type: Mailchimp.SurveySectionRequest.Question.TypeValue,
            id: String? = nil,
            isRequired: Bool? = nil,
            hasOther: Bool? = nil,
            otherLabel: String? = nil,
            rangeLowLabel: String? = nil,
            rangeHighLabel: String? = nil,
            rangeLowValue: Int64? = nil,
            rangeHighValue: Int64? = nil,
            rangePresentation: String? = nil,
            placeholderLabel: String? = nil,
            subscribeCheckboxEnabled: Bool? = nil,
            subscribeCheckboxLabel: String? = nil,
            shouldAutoTag: Bool? = nil,
            options: [Mailchimp.SurveySectionRequest.Question.Options]? = nil,
            mergeField: JSON? = nil
        ) {
            self.query = query
            self.type = type
            self.id = id
            self.isRequired = isRequired
            self.hasOther = hasOther
            self.otherLabel = otherLabel
            self.rangeLowLabel = rangeLowLabel
            self.rangeHighLabel = rangeHighLabel
            self.rangeLowValue = rangeLowValue
            self.rangeHighValue = rangeHighValue
            self.rangePresentation = rangePresentation
            self.placeholderLabel = placeholderLabel
            self.subscribeCheckboxEnabled = subscribeCheckboxEnabled
            self.subscribeCheckboxLabel = subscribeCheckboxLabel
            self.shouldAutoTag = shouldAutoTag
            self.options = options
            self.mergeField = mergeField
        }
    }
}
