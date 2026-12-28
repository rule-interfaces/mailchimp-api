public import IETF_RFC_9110
public import Mailchimp_API_Types_1

extension Mailchimp {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, title: String?, detail: String?, instance: String?)
        case unreachable
        case unreadable
    }
}
