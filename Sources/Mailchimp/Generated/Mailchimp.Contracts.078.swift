public import Mailchimp_Publications

extension Mailchimp.Path {
    public struct Audience: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
    }
}

extension Mailchimp.Path {
    public func audience(_ audienceId: String) -> Mailchimp.Path.Audience { .init(contract: contract, audienceId: audienceId) }
}
