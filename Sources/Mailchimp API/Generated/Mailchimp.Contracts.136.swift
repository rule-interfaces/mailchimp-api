public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_3
public import Mailchimp_API_Types

extension Mailchimp.Path {
    public struct List: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path {
    public func list(_ listId: String) -> Mailchimp.Path.List { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        includeTotalContacts: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList {
        try await self.contract.lists.get(listId: self.listId, MailchimpContracts3.Lists.Request.GetQuery(fields: fields, excludeFields: excludeFields, includeTotalContacts: includeTotalContacts))
    }

    public func batchMembers(
        members: [MailchimpContracts3.Lists.Request.BatchMembers.Members],
        skipMergeValidation: Bool? = nil,
        skipDuplicateCheck: Bool? = nil,
        syncTags: Bool? = nil,
        updateExisting: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Reply.BatchMembers {
        try await self.contract.lists.batchMembers(
            listId: self.listId,
            MailchimpContracts3.Lists.Request.BatchMembersQuery(skipMergeValidation: skipMergeValidation, skipDuplicateCheck: skipDuplicateCheck),
            MailchimpContracts3.Lists.Request.BatchMembers(members: members, syncTags: syncTags, updateExisting: updateExisting)
        )
    }

    public func update(
        campaignDefaults: MailchimpContracts3.Lists.Request.Update.CampaignDefaults? = nil,
        contact: MailchimpContracts3.Lists.Request.Update.Contact? = nil,
        doubleOptin: Bool? = nil,
        emailTypeOption: Bool? = nil,
        marketingPermissions: Bool? = nil,
        name: String? = nil,
        notifyOnSubscribe: String? = nil,
        notifyOnUnsubscribe: String? = nil,
        permissionReminder: String? = nil,
        useArchiveBar: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList {
        try await self.contract.lists.update(
            listId: self.listId,
            MailchimpContracts3.Lists.Request.Update(
                campaignDefaults: campaignDefaults,
                contact: contact,
                doubleOptin: doubleOptin,
                emailTypeOption: emailTypeOption,
                marketingPermissions: marketingPermissions,
                name: name,
                notifyOnSubscribe: notifyOnSubscribe,
                notifyOnUnsubscribe: notifyOnUnsubscribe,
                permissionReminder: permissionReminder,
                useArchiveBar: useArchiveBar
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.delete(listId: self.listId) }
}
