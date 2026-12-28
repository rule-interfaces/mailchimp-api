import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Audience.Contact.Actions {
    public struct Archive: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
        package let contactId: String
    }
}

extension Mailchimp.Path.Audience.Contact.Actions {
    public var archive: Mailchimp.Path.Audience.Contact.Actions.Archive { .init(contract: contract, audienceId: audienceId, contactId: contactId) }
}

extension Mailchimp.Path.Audience.Contact.Actions.Archive {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.audiences.contacts.actions.archive.create(audienceId: self.audienceId, contactId: self.contactId) }
}
