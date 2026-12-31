public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_3
public import Mailchimp_API_Types
public import Mailchimp_API_Types_2

extension Mailchimp.Path.List {
    public struct Member: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List {
    public func member(_ subscriberHash: String) -> Mailchimp.Path.List.Member { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.get(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func upsert(
        emailAddress: String,
        skipMergeValidation: Bool? = nil,
        emailType: String? = nil,
        interests: [String: Bool]? = nil,
        ipOpt: String? = nil,
        ipSignup: String? = nil,
        language: String? = nil,
        location: MailchimpContracts3.Lists.Members.Request.Upsert.Location? = nil,
        marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Upsert.MarketingPermissions]? = nil,
        mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Upsert.MergeFields]? = nil,
        status: MailchimpContracts3.Lists.Members.Request.Upsert.Status? = nil,
        statusIfNew: MailchimpContracts3.Lists.Members.Request.Upsert.StatusIfNew? = nil,
        tags: [String]? = nil,
        timestampOpt: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampOpt? = nil,
        timestampSignup: MailchimpContracts3.Lists.Members.Request.Upsert.TimestampSignup? = nil,
        vip: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.upsert(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Request.UpsertQuery(skipMergeValidation: skipMergeValidation),
            MailchimpContracts3.Lists.Members.Request.Upsert(
                emailAddress: emailAddress,
                emailType: emailType,
                interests: interests,
                ipOpt: ipOpt,
                ipSignup: ipSignup,
                language: language,
                location: location,
                marketingPermissions: marketingPermissions,
                mergeFields: mergeFields,
                status: status,
                statusIfNew: statusIfNew,
                tags: tags,
                timestampOpt: timestampOpt,
                timestampSignup: timestampSignup,
                vip: vip
            )
        )
    }

    public func update(
        skipMergeValidation: Bool? = nil,
        emailAddress: String? = nil,
        emailType: String? = nil,
        interests: [String: Bool]? = nil,
        ipOpt: String? = nil,
        ipSignup: String? = nil,
        language: String? = nil,
        location: MailchimpContracts3.Lists.Members.Request.Update.Location? = nil,
        marketingPermissions: [MailchimpContracts3.Lists.Members.Request.Update.MarketingPermissions]? = nil,
        mergeFields: [String: MailchimpContracts3.Lists.Members.Request.Update.MergeFields]? = nil,
        status: MailchimpContracts3.Lists.Members.Request.Update.Status? = nil,
        timestampOpt: MailchimpContracts3.Lists.Members.Request.Update.TimestampOpt? = nil,
        timestampSignup: MailchimpContracts3.Lists.Members.Request.Update.TimestampSignup? = nil,
        vip: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.update(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Request.UpdateQuery(skipMergeValidation: skipMergeValidation),
            MailchimpContracts3.Lists.Members.Request.Update(
                emailAddress: emailAddress,
                emailType: emailType,
                interests: interests,
                ipOpt: ipOpt,
                ipSignup: ipSignup,
                language: language,
                location: location,
                marketingPermissions: marketingPermissions,
                mergeFields: mergeFields,
                status: status,
                timestampOpt: timestampOpt,
                timestampSignup: timestampSignup,
                vip: vip
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.members.delete(listId: self.listId, subscriberHash: self.subscriberHash) }
}
