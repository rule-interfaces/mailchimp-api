public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct SmsCampaigns: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var smsCampaigns: Mailchimp.Path.SmsCampaigns { .init(contract: contract) }
}

extension Mailchimp.Path.SmsCampaigns {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.SmsCampaigns.Reply.List {
        try await self.contract.smsCampaigns.list(MailchimpContracts4.SmsCampaigns.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(name: String, listId: Int64, folderId: String? = nil, segments: [Int64]? = nil, excludedSegments: [Int64]? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SmsCampaign {
        try await self.contract.smsCampaigns.create(
            MailchimpContracts4.SmsCampaigns.Request.Create(name: name, listId: listId, folderId: folderId, segments: segments, excludedSegments: excludedSegments)
        )
    }
}
