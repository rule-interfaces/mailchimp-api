public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member {
    public struct ActivityFeed: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var activityFeed: Mailchimp.Path.List.Member.ActivityFeed { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.ActivityFeed {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        activityFilters: Mailchimp.Joined<MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery.ActivityFilters>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.ActivityFeed.Reply.List {
        try await self.contract.lists.members.activityFeed.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.ActivityFeed.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, activityFilters: activityFilters)
        )
    }
}
