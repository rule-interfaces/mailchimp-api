public import Mailchimp_Publications

extension Mailchimp.Path.Audience.Contact {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
        package let contactId: String
    }
}

extension Mailchimp.Path.Audience.Contact {
    public var actions: Mailchimp.Path.Audience.Contact.Actions { .init(contract: contract, audienceId: audienceId, contactId: contactId) }
}
