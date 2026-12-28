public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member {
    public struct Activity: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var activity: Mailchimp.Path.List.Member.Activity { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Activity {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        action: Mailchimp.Joined<MailchimpContracts3.Lists.Members.Activity.Request.ListQuery.Action>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Activity.Reply.List {
        try await self.contract.lists.members.activity.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Activity.Request.ListQuery(fields: fields, excludeFields: excludeFields, action: action)
        )
    }
}
