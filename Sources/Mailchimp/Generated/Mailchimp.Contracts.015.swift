public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Conversations: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var conversations: Mailchimp.Path.Conversations { .init(contract: contract) }
}

extension Mailchimp.Path.Conversations {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        hasUnreadMessages: MailchimpContracts1.Conversations.Request.ListQuery.HasUnreadMessages? = nil,
        listId: String? = nil,
        campaignId: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Conversations.Reply.List {
        try await self.contract.conversations.list(
            MailchimpContracts1.Conversations.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                hasUnreadMessages: hasUnreadMessages,
                listId: listId,
                campaignId: campaignId
            )
        )
    }
}
