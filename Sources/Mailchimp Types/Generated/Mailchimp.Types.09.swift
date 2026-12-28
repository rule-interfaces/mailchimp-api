import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupForm: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: [Mailchimp.SignupForm.Links]?
        public var contents: [Mailchimp.SignupForm.Contents]?
        public var header: Mailchimp.SignupForm.Header?
        public var listId: String?
        public var signupFormUrl: String?
        public var styles: [Mailchimp.SignupForm.Styles]?

        public init(
            links: [Mailchimp.SignupForm.Links]? = nil,
            contents: [Mailchimp.SignupForm.Contents]? = nil,
            header: Mailchimp.SignupForm.Header? = nil,
            listId: String? = nil,
            signupFormUrl: String? = nil,
            styles: [Mailchimp.SignupForm.Styles]? = nil
        ) {
            self.links = links
            self.contents = contents
            self.header = header
            self.listId = listId
            self.signupFormUrl = signupFormUrl
            self.styles = styles
        }
    }
}

extension Mailchimp.SignupForm.Links.Method {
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

extension Mailchimp.SignupForm.Links {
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

extension Mailchimp.SignupForm.Contents.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup_message": .signupMessage
            case "unsub_message": .unsubMessage
            case "signup_thank_you_title": .signupThankYouTitle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signupMessage: "signup_message"
        case .unsubMessage: "unsub_message"
        case .signupThankYouTitle: "signup_thank_you_title"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SignupForm.Contents {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signupMessage
        case unsubMessage
        case signupThankYouTitle
        case other(String)
    }
}

extension Mailchimp.SignupForm.Header.ImageAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "left": .left
            case "center": .center
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .left: "left"
        case .center: "center"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SignupForm.Header.ImageBorderStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "solid": .solid
            case "dotted": .dotted
            case "dashed": .dashed
            case "double": .double
            case "groove": .groove
            case "outset": .outset
            case "inset": .inset
            case "ridge": .ridge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .solid: "solid"
        case .dotted: "dotted"
        case .dashed: "dashed"
        case .double: "double"
        case .groove: "groove"
        case .outset: "outset"
        case .inset: "inset"
        case .ridge: "ridge"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SignupForm.Header.ImageTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "_blank": .blank
            case "null": .null
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blank: "_blank"
        case .null: "null"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SignupForm.Header {
    public enum ImageAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case left
        case center
        case right
        case other(String)
    }
}

extension Mailchimp.SignupForm.Header {
    public enum ImageBorderStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case solid
        case dotted
        case dashed
        case double
        case groove
        case outset
        case inset
        case ridge
        case other(String)
    }
}

extension Mailchimp.SignupForm.Header {
    public enum ImageTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blank
        case null
        case other(String)
    }
}

extension Mailchimp.SignupForm.Styles.Selector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "page_background": .pageBackground
            case "page_header": .pageHeader
            case "page_outer_wrapper": .pageOuterWrapper
            case "body_background": .bodyBackground
            case "body_link_style": .bodyLinkStyle
            case "forms_buttons": .formsButtons
            case "forms_buttons_hovered": .formsButtonsHovered
            case "forms_field_label": .formsFieldLabel
            case "forms_field_text": .formsFieldText
            case "forms_required": .formsRequired
            case "forms_required_legend": .formsRequiredLegend
            case "forms_help_text": .formsHelpText
            case "forms_errors": .formsErrors
            case "monkey_rewards_badge": .monkeyRewardsBadge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pageBackground: "page_background"
        case .pageHeader: "page_header"
        case .pageOuterWrapper: "page_outer_wrapper"
        case .bodyBackground: "body_background"
        case .bodyLinkStyle: "body_link_style"
        case .formsButtons: "forms_buttons"
        case .formsButtonsHovered: "forms_buttons_hovered"
        case .formsFieldLabel: "forms_field_label"
        case .formsFieldText: "forms_field_text"
        case .formsRequired: "forms_required"
        case .formsRequiredLegend: "forms_required_legend"
        case .formsHelpText: "forms_help_text"
        case .formsErrors: "forms_errors"
        case .monkeyRewardsBadge: "monkey_rewards_badge"
        case .other(let value): value
        }
    }
}

extension Mailchimp.SignupForm.Styles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var property: String?
        public var value: String?

        public init(property: String? = nil, value: String? = nil) {
            self.property = property
            self.value = value
        }
    }
}

extension Mailchimp.SignupForm.Styles {
    public enum Selector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageBackground
        case pageHeader
        case pageOuterWrapper
        case bodyBackground
        case bodyLinkStyle
        case formsButtons
        case formsButtonsHovered
        case formsFieldLabel
        case formsFieldText
        case formsRequired
        case formsRequiredLegend
        case formsHelpText
        case formsErrors
        case monkeyRewardsBadge
        case other(String)
    }
}

extension Mailchimp.SignupForm {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: Mailchimp.SignupForm.Links.Method?
        public var rel: String?
        public var schema: String?
        @Named("targetSchema")
        public var targetSchema: String?

        public init(href: String? = nil, method: Mailchimp.SignupForm.Links.Method? = nil, rel: String? = nil, schema: String? = nil, targetSchema: String? = nil) {
            self.href = href
            self.method = method
            self.rel = rel
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension Mailchimp.SignupForm {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contents: Hashable, Sendable, JSON.Coded {
        public var section: Mailchimp.SignupForm.Contents.Section?
        public var value: String?

        public init(section: Mailchimp.SignupForm.Contents.Section? = nil, value: String? = nil) {
            self.section = section
            self.value = value
        }
    }
}

extension Mailchimp.SignupForm {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var imageAlign: Mailchimp.SignupForm.Header.ImageAlign?
        public var imageAlt: String?
        public var imageBorderColor: String?
        public var imageBorderStyle: Mailchimp.SignupForm.Header.ImageBorderStyle?
        public var imageBorderWidth: String?
        public var imageHeight: String?
        public var imageLink: String?
        public var imageTarget: Mailchimp.SignupForm.Header.ImageTarget?
        public var imageUrl: String?
        public var imageWidth: String?
        public var text: String?

        public init(
            imageAlign: Mailchimp.SignupForm.Header.ImageAlign? = nil,
            imageAlt: String? = nil,
            imageBorderColor: String? = nil,
            imageBorderStyle: Mailchimp.SignupForm.Header.ImageBorderStyle? = nil,
            imageBorderWidth: String? = nil,
            imageHeight: String? = nil,
            imageLink: String? = nil,
            imageTarget: Mailchimp.SignupForm.Header.ImageTarget? = nil,
            imageUrl: String? = nil,
            imageWidth: String? = nil,
            text: String? = nil
        ) {
            self.imageAlign = imageAlign
            self.imageAlt = imageAlt
            self.imageBorderColor = imageBorderColor
            self.imageBorderStyle = imageBorderStyle
            self.imageBorderWidth = imageBorderWidth
            self.imageHeight = imageHeight
            self.imageLink = imageLink
            self.imageTarget = imageTarget
            self.imageUrl = imageUrl
            self.imageWidth = imageWidth
            self.text = text
        }
    }
}

extension Mailchimp.SignupForm {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Styles: Hashable, Sendable, JSON.Coded {
        public var options: [Mailchimp.SignupForm.Styles.Options]?
        public var selector: Mailchimp.SignupForm.Styles.Selector?

        public init(options: [Mailchimp.SignupForm.Styles.Options]? = nil, selector: Mailchimp.SignupForm.Styles.Selector? = nil) {
            self.options = options
            self.selector = selector
        }
    }
}
