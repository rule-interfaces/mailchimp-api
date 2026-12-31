public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
public import Mailchimp
public import Mailchimp_API_Contracts_1
public import Mailchimp_API_Types
public import Mailchimp_API_Types_1

extension Mailchimp.Path.Audience {
    public struct Contacts: Sendable {
        package let contract: MailchimpContracts.API
        package let audienceId: String
    }
}

extension Mailchimp.Path.Audience {
    public var contacts: Mailchimp.Path.Audience.Contacts { .init(contract: contract, audienceId: audienceId) }
}

extension Mailchimp.Path.Audience.Contacts {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        cursor: String? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortField: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts1.Audiences.Contacts.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Audiences.Contacts.Reply.List {
        try await self.contract.audiences.contacts.list(
            audienceId: self.audienceId,
            MailchimpContracts1.Audiences.Contacts.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                cursor: cursor,
                createdBefore: createdBefore,
                createdSince: createdSince,
                updatedBefore: updatedBefore,
                updatedSince: updatedSince,
                sortField: sortField,
                sortDir: sortDir
            )
        )
    }

    public func create(
        mergeFieldValidationMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.MergeFieldValidationMode? = nil,
        dataMode: MailchimpContracts1.Audiences.Contacts.Request.CreateQuery.DataMode? = nil,
        emailChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.EmailChannel? = nil,
        language: String? = nil,
        mergeFields: JSON? = nil,
        smsChannel: MailchimpContracts1.Audiences.Contacts.Request.Create.SmsChannel? = nil,
        tags: [MailchimpContracts1.Audiences.Contacts.Request.Create.Tags]? = nil,
        updateExisting: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.AudiencesContact {
        try await self.contract.audiences.contacts.create(
            audienceId: self.audienceId,
            MailchimpContracts1.Audiences.Contacts.Request.CreateQuery(mergeFieldValidationMode: mergeFieldValidationMode, dataMode: dataMode),
            MailchimpContracts1.Audiences.Contacts.Request.Create(
                emailChannel: emailChannel,
                language: language,
                mergeFields: mergeFields,
                smsChannel: smsChannel,
                tags: tags,
                updateExisting: updateExisting
            )
        )
    }
}
