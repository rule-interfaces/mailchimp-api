public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member {
    public struct Tags: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var tags: Mailchimp.Path.List.Member.Tags { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Tags {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Tags.Reply.List {
        try await self.contract.lists.members.tags.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Tags.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(tags: [MailchimpContracts3.Lists.Members.Tags.Request.Create.Tags], isSyncing: Bool? = nil) async throws(Mailchimp.Failure) {
        try await self.contract.lists.members.tags.create(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Tags.Request.Create(tags: tags, isSyncing: isSyncing)
        )
    }
}
