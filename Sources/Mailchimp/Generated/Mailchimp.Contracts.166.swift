public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct Segment: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let segmentId: String
    }
}

extension Mailchimp.Path.List {
    public func segment(_ segmentId: String) -> Mailchimp.Path.List.Segment { .init(contract: contract, listId: listId, segmentId: segmentId) }
}

extension Mailchimp.Path.List.Segment {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        includeCleaned: Bool? = nil,
        includeTransactional: Bool? = nil,
        includeUnsubscribed: Bool? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.List {
        try await self.contract.lists.segments.get(
            listId: self.listId,
            segmentId: self.segmentId,
            MailchimpContracts3.Lists.Segments.Request.GetQuery(
                fields: fields,
                excludeFields: excludeFields,
                includeCleaned: includeCleaned,
                includeTransactional: includeTransactional,
                includeUnsubscribed: includeUnsubscribed
            )
        )
    }

    public func batchMembers(membersToAdd: [String]? = nil, membersToRemove: [String]? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Reply.BatchMembers {
        try await self.contract.lists.segments.batchMembers(
            listId: self.listId,
            segmentId: self.segmentId,
            MailchimpContracts3.Lists.Segments.Request.BatchMembers(membersToAdd: membersToAdd, membersToRemove: membersToRemove)
        )
    }

    public func update(
        name: String? = nil,
        options: MailchimpContracts3.Lists.Segments.Request.Update.Options? = nil,
        staticSegment: [String]? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.List {
        try await self.contract.lists.segments.update(
            listId: self.listId,
            segmentId: self.segmentId,
            MailchimpContracts3.Lists.Segments.Request.Update(name: name, options: options, staticSegment: staticSegment)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.segments.delete(listId: self.listId, segmentId: self.segmentId) }
}
