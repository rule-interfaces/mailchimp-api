public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct SearchMembers: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var searchMembers: Mailchimp.Path.SearchMembers { .init(contract: contract) }
}

extension Mailchimp.Path.SearchMembers {
    public func get(
        query: String,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        listId: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.SearchMembers.Reply.Get {
        try await self.contract.searchMembers.get(MailchimpContracts4.SearchMembers.Request.GetQuery(query: query, fields: fields, excludeFields: excludeFields, listId: listId))
    }
}
