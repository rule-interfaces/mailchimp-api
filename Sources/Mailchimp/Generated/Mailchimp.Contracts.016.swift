public import Mailchimp_Publications

extension Mailchimp.Path {
    public struct CustomerJourneys: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var customerJourneys: Mailchimp.Path.CustomerJourneys { .init(contract: contract) }
}
