public import Mailchimp_Publications

extension Mailchimp.Path.Domain {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let domainName: String
    }
}

extension Mailchimp.Path.Domain {
    public var actions: Mailchimp.Path.Domain.Actions { .init(contract: contract, domainName: domainName) }
}
