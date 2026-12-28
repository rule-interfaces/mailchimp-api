public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct InterestCategories: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var interestCategories: Mailchimp.Path.List.InterestCategories { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.InterestCategories {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: String? = nil,
        sortField: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortField? = nil,
        sortDir: MailchimpContracts3.Lists.InterestCategories.Request.ListQuery.SortDir? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.InterestCategories.Reply.List {
        try await self.contract.lists.interestCategories.list(
            listId: self.listId,
            MailchimpContracts3.Lists.InterestCategories.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                type: type,
                sortField: sortField,
                sortDir: sortDir
            )
        )
    }

    public func create(
        title: String,
        type: MailchimpContracts3.Lists.InterestCategories.Request.Create.TypeValue,
        displayOrder: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory {
        try await self.contract.lists.interestCategories.create(listId: self.listId, MailchimpContracts3.Lists.InterestCategories.Request.Create(title: title, type: type, displayOrder: displayOrder))
    }
}
