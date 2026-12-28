public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct Segments: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var segments: Mailchimp.Path.List.Segments { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Segments {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: String? = nil,
        sinceCreatedAt: String? = nil,
        beforeCreatedAt: String? = nil,
        includeCleaned: Bool? = nil,
        includeTransactional: Bool? = nil,
        includeUnsubscribed: Bool? = nil,
        sinceUpdatedAt: String? = nil,
        beforeUpdatedAt: String? = nil,
        excludeType: MailchimpContracts3.Lists.Segments.Request.ListQuery.ExcludeType? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Reply.List {
        try await self.contract.lists.segments.list(
            listId: self.listId,
            MailchimpContracts3.Lists.Segments.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                type: type,
                sinceCreatedAt: sinceCreatedAt,
                beforeCreatedAt: beforeCreatedAt,
                includeCleaned: includeCleaned,
                includeTransactional: includeTransactional,
                includeUnsubscribed: includeUnsubscribed,
                sinceUpdatedAt: sinceUpdatedAt,
                beforeUpdatedAt: beforeUpdatedAt,
                excludeType: excludeType
            )
        )
    }

    public func create(name: String, options: MailchimpContracts3.Lists.Segments.Request.Create.Options? = nil, staticSegment: [String]? = nil) async throws(Mailchimp.Failure) -> Mailchimp.List {
        try await self.contract.lists.segments.create(listId: self.listId, MailchimpContracts3.Lists.Segments.Request.Create(name: name, options: options, staticSegment: staticSegment))
    }
}
