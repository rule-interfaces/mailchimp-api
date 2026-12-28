public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List.Member {
    public struct Notes: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var notes: Mailchimp.Path.List.Member.Notes { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Notes {
    public func list(
        sortField: MailchimpContracts3.Lists.Members.Notes.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts3.Lists.Members.Notes.Request.ListQuery.SortDir? = nil,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Notes.Reply.List {
        try await self.contract.lists.members.notes.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Notes.Request.ListQuery(sortField: sortField, sortDir: sortDir, fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(note: String) async throws(Mailchimp.Failure) -> Mailchimp.MemberNotes {
        try await self.contract.lists.members.notes.create(listId: self.listId, subscriberHash: self.subscriberHash, MailchimpContracts3.Lists.Members.Notes.Request.Create(note: note))
    }
}
