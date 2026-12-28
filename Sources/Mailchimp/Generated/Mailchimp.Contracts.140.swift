public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct GrowthHistory: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var growthHistory: Mailchimp.Path.List.GrowthHistory { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.GrowthHistory {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        sortField: String? = nil,
        sortDir: MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.GrowthHistory.Reply.List {
        try await self.contract.lists.growthHistory.list(
            listId: self.listId,
            MailchimpContracts3.Lists.GrowthHistory.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, sortField: sortField, sortDir: sortDir)
        )
    }
}
