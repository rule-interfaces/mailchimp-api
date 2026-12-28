public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Campaigns: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var campaigns: Mailchimp.Path.Campaigns { .init(contract: contract) }
}

extension Mailchimp.Path.Campaigns {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: MailchimpContracts1.Campaigns.Request.ListQuery.TypeValue? = nil,
        status: MailchimpContracts1.Campaigns.Request.ListQuery.Status? = nil,
        beforeSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        beforeCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        listId: String? = nil,
        folderId: String? = nil,
        memberId: String? = nil,
        sortField: MailchimpContracts1.Campaigns.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts1.Campaigns.Request.ListQuery.SortDir? = nil,
        includeResendShortcutEligibility: Bool? = nil,
        includeResendShortcutUsage: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Campaigns.Reply.List {
        try await self.contract.campaigns.list(
            MailchimpContracts1.Campaigns.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                type: type,
                status: status,
                beforeSendTime: beforeSendTime,
                sinceSendTime: sinceSendTime,
                beforeCreateTime: beforeCreateTime,
                sinceCreateTime: sinceCreateTime,
                listId: listId,
                folderId: folderId,
                memberId: memberId,
                sortField: sortField,
                sortDir: sortDir,
                includeResendShortcutEligibility: includeResendShortcutEligibility,
                includeResendShortcutUsage: includeResendShortcutUsage
            )
        )
    }

    public func create(
        type: MailchimpContracts1.Campaigns.Request.Create.TypeValue,
        contentType: MailchimpContracts1.Campaigns.Request.Create.ContentType? = nil,
        recipients: MailchimpContracts1.Campaigns.Request.Create.Recipients? = nil,
        rssOpts: MailchimpContracts1.Campaigns.Request.Create.RssOpts? = nil,
        settings: MailchimpContracts1.Campaigns.Request.Create.Settings? = nil,
        socialCard: MailchimpContracts1.Campaigns.Request.Create.SocialCard? = nil,
        tracking: Mailchimp.CampaignTrackingOptions? = nil,
        variateSettings: MailchimpContracts1.Campaigns.Request.Create.VariateSettings? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.Campaign {
        try await self.contract.campaigns.create(
            MailchimpContracts1.Campaigns.Request.Create(
                type: type,
                contentType: contentType,
                recipients: recipients,
                rssOpts: rssOpts,
                settings: settings,
                socialCard: socialCard,
                tracking: tracking,
                variateSettings: variateSettings
            )
        )
    }
}
