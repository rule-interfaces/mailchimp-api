public import Form
public import JSON
public import Mailchimp
public import Mailchimp_API_Contracts_1
public import Mailchimp_API_Types
public import Mailchimp_API_Types_1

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
        mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.MergeFieldValidationMode? = nil,
        dataMode: MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery.DataMode? = nil,
        emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.EmailChannel? = nil,
        language: String? = nil,
        mergeFields: JSON? = nil,
        smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Update.SmsChannel? = nil,
        tags: [MailchimpContracts1.Audiences.Contacts.Request.Update.Tags]? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact {
        try await self.contract.audiences.contacts.update(
            audienceId: self.audienceId,
            contactId: self.contactId,
            MailchimpContracts1.Audiences.Contacts.Request.UpdateQuery(mergeFieldValidationMode: mergeFieldValidationMode, dataMode: dataMode),
            MailchimpContracts1.Audiences.Contacts.Request.Update(emailChannel: emailChannel, language: language, mergeFields: mergeFields, smsChannel: smsChannel, tags: tags)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.audiences.contacts.delete(audienceId: self.audienceId, contactId: self.contactId) }
}
