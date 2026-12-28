import Coder_Macros
public import JSON
public import JSON_Macros
public import Mailchimp_API_Types_1

extension Mailchimp.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var title: String?
        public var detail: String?
        public var instance: String?

        public init(title: String? = nil, detail: String? = nil, instance: String? = nil) {
            self.title = title
            self.detail = detail
            self.instance = instance
        }
    }
}
