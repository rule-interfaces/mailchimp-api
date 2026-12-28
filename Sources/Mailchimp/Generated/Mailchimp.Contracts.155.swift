public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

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
        _ query: MailchimpContracts3.Lists.Members.Request.UpsertQuery,
        _ request: MailchimpContracts3.Lists.Members.Request.Upsert
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.upsert(listId: self.listId, subscriberHash: self.subscriberHash, query, request)
    }

    public func update(
        _ query: MailchimpContracts3.Lists.Members.Request.UpdateQuery,
        _ request: MailchimpContracts3.Lists.Members.Request.Update
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListMembers {
        try await self.contract.lists.members.update(listId: self.listId, subscriberHash: self.subscriberHash, query, request)
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.members.delete(listId: self.listId, subscriberHash: self.subscriberHash) }
}
