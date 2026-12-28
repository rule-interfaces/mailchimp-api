public import Mailchimp_Publications

extension Mailchimp.Path {
    public struct Audiences: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var audiences: Mailchimp.Path.Audiences { .init(contract: contract) }
}
