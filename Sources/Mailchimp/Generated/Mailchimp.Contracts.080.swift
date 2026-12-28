public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Audience {
    public struct Contact: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
        package let contactId: String
    }
}

extension Mailchimp.Path.Audience {
    public func contact(_ contactId: String) -> Mailchimp.Path.Audience.Contact { .init(contract: contract, audienceId: audienceId, contactId: contactId) }
}

extension Mailchimp.Path.Audience.Contact {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact {
        try await self.contract.audiences.contacts.get(
            audienceId: self.audienceId,
            contactId: self.contactId,
            MailchimpContracts1.Audiences.Contacts.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        _ query: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery,
        _ request: MailchimpContracts1.Audiences.Contacts.Request.Update
    ) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact {
        try await self.contract.audiences.contacts.update(audienceId: self.audienceId, contactId: self.contactId, query, request)
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.audiences.contacts.delete(audienceId: self.audienceId, contactId: self.contactId) }
}
