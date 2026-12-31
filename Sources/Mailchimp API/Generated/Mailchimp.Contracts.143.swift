public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_3
public import Mailchimp_API_Types
public import Mailchimp_API_Types_2

extension Mailchimp.Path.List {
    public struct Members: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var members: Mailchimp.Path.List.Members { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Members {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        emailType: String? = nil,
        status: MailchimpContracts3.Lists.Members.Request.ListQuery.Status? = nil,
        sinceTimestampOpt: String? = nil,
        beforeTimestampOpt: String? = nil,
        sinceLastChanged: String? = nil,
        beforeLastChanged: String? = nil,
        uniqueEmailId: String? = nil,
        vipOnly: Bool? = nil,
        interestCategoryId: String? = nil,
        interestIds: String? = nil,
        interestMatch: MailchimpContracts3.Lists.Members.Request.ListQuery.InterestMatch? = nil,
        sortField: MailchimpContracts3.Lists.Members.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts3.Lists.Members.Request.ListQuery.SortDir? = nil,
        sinceLastCampaign: Bool? = nil,
        unsubscribedSince: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Reply.List {
        try await self.contract.lists.members.list(
            listId: self.listId,
            MailchimpContracts3.Lists.Members.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                emailType: emailType,
                status: status,
                sinceTimestampOpt: sinceTimestampOpt,
                beforeTimestampOpt: beforeTimestampOpt,
                sinceLastChanged: sinceLastChanged,
                beforeLastChanged: beforeLastChanged,
                uniqueEmailId: uniqueEmailId,
                vipOnly: vipOnly,
                interestCategoryId: interestCategoryId,
                interestIds: interestIds,
                interestMatch: interestMatch,
                sortField: sortField,
                sortDir: sortDir,
                sinceLastCampaign: sinceLastCampaign,
                unsubscribedSince: unsubscribedSince
            )
        )
    }

    public func create(
        emailAddress: String,
        status: MailchimpContracts3.Lists.Members.Request.Create.Status,
        skipMergeValidation: Bool? = nil,
        emailType: String? = nil,
        interests: [String: Bool]? = nil,
        ipOpt: String? = nil,
        ipSignup: String? = nil,
        language: String? = nil,
        location: MailchimpContracts3.Lists.Members.Request.Create.Location? = nil,
        marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Create.MarketingPermissions]? = nil,
        mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Create.MergeFields]? = nil,
        tags: [String]? = nil,
        timestampOpt: MailchimpContracts3.Lists.Members.Request.Create.TimestampOpt? = nil,
        timestampSignup: MailchimpContracts3.Lists.Members.Request.Create.TimestampSignup? = nil,
        vip: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.create(
            listId: self.listId,
            MailchimpContracts3.Lists.Members.Request.CreateQuery(skipMergeValidation: skipMergeValidation),
            MailchimpContracts3.Lists.Members.Request.Create(
                emailAddress: emailAddress,
                status: status,
                emailType: emailType,
                interests: interests,
                ipOpt: ipOpt,
                ipSignup: ipSignup,
                language: language,
                location: location,
                marketingPermissions: marketingPermissions,
                mergeFields: mergeFields,
                tags: tags,
                timestampOpt: timestampOpt,
                timestampSignup: timestampSignup,
                vip: vip
            )
        )
    }
}
