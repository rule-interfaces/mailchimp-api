import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Audience.Contact.Actions {
    public struct Forget: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
        package let contactId: String
    }
}

extension Mailchimp.Path.Audience.Contact.Actions {
    public var forget: Mailchimp.Path.Audience.Contact.Actions.Forget { .init(contract: contract, audienceId: audienceId, contactId: contactId) }
}

extension Mailchimp.Path.Audience.Contact.Actions.Forget {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.audiences.contacts.actions.forget.create(audienceId: self.audienceId, contactId: self.contactId) }
}
