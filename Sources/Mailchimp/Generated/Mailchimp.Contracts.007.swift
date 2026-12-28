public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Segments: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var segments: Mailchimp.Path.Segments { .init(contract: contract) }
}

extension Mailchimp.Path.Segments {
    public func list(
        listId: String,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        cursor: String? = nil,
        sortField: MailchimpContracts1.Segments.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts1.Segments.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.List {
        try await self.contract.segments.list(
            MailchimpContracts1.Segments.Request.ListQuery(listId: listId, fields: fields, excludeFields: excludeFields, count: count, cursor: cursor, sortField: sortField, sortDir: sortDir)
        )
    }

    public func create(definition: Mailchimp.SegmentDefinition, listId: String, name: String) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Create {
        try await self.contract.segments.create(MailchimpContracts1.Segments.Request.Create(definition: definition, listId: listId, name: name))
    }
}
