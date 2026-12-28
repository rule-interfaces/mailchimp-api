public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Lists: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var lists: Mailchimp.Path.Lists { .init(contract: contract) }
}

extension Mailchimp.Path.Lists {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        beforeDateCreated: String? = nil,
        sinceDateCreated: String? = nil,
        beforeCampaignLastSent: String? = nil,
        sinceCampaignLastSent: String? = nil,
        email: String? = nil,
        sortField: String? = nil,
        sortDir: MailchimpContracts3.Lists.Request.ListQuery.SortDir? = nil,
        hasEcommerceStore: Bool? = nil,
        includeTotalContacts: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Reply.List {
        try await self.contract.lists.list(
            MailchimpContracts3.Lists.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                beforeDateCreated: beforeDateCreated,
                sinceDateCreated: sinceDateCreated,
                beforeCampaignLastSent: beforeCampaignLastSent,
                sinceCampaignLastSent: sinceCampaignLastSent,
                email: email,
                sortField: sortField,
                sortDir: sortDir,
                hasEcommerceStore: hasEcommerceStore,
                includeTotalContacts: includeTotalContacts
            )
        )
    }

    public func create(
        campaignDefaults: MailchimpContracts3.Lists.Request.Create.CampaignDefaults,
        contact: MailchimpContracts3.Lists.Request.Create.Contact,
        emailTypeOption: Bool,
        name: String,
        permissionReminder: String,
        doubleOptin: Bool? = nil,
        marketingPermissions: Bool? = nil,
        notifyOnSubscribe: String? = nil,
        notifyOnUnsubscribe: String? = nil,
        useArchiveBar: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberList {
        try await self.contract.lists.create(
            MailchimpContracts3.Lists.Request.Create(
                campaignDefaults: campaignDefaults,
                contact: contact,
                emailTypeOption: emailTypeOption,
                name: name,
                permissionReminder: permissionReminder,
                doubleOptin: doubleOptin,
                marketingPermissions: marketingPermissions,
                notifyOnSubscribe: notifyOnSubscribe,
                notifyOnUnsubscribe: notifyOnUnsubscribe,
                useArchiveBar: useArchiveBar
            )
        )
    }
}
