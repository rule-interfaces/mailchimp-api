public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member {
    public struct Goals: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var goals: Mailchimp.Path.List.Member.Goals { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Goals {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Goals.Reply.List {
        try await self.contract.lists.members.goals.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Goals.Request.ListQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
