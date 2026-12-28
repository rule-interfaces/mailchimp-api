public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct TagSearch: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var tagSearch: Mailchimp.Path.List.TagSearch { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.TagSearch {
    public func list(name: String? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.TagSearch.Reply.List {
        try await self.contract.lists.tagSearch.list(listId: self.listId, MailchimpContracts3.Lists.TagSearch.Request.ListQuery(name: name))
    }
}
