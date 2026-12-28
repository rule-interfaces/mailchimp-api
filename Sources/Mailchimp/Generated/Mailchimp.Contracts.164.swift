public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List.Member {
    public struct Note: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
        package let noteId: String
    }
}

extension Mailchimp.Path.List.Member {
    public func note(_ noteId: String) -> Mailchimp.Path.List.Member.Note { .init(contract: contract, listId: listId, subscriberHash: subscriberHash, noteId: noteId) }
}

extension Mailchimp.Path.List.Member.Note {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.MemberNotes {
        try await self.contract.lists.members.notes.get(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            noteId: self.noteId,
            MailchimpContracts3.Lists.Members.Notes.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(note: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.MemberNotes {
        try await self.contract.lists.members.notes.update(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            noteId: self.noteId,
            MailchimpContracts3.Lists.Members.Notes.Request.Update(note: note)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.members.notes.delete(listId: self.listId, subscriberHash: self.subscriberHash, noteId: self.noteId) }
}
