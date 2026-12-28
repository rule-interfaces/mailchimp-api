public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List.InterestCategory {
    public struct Interests: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let interestCategoryId: String
    }
}

extension Mailchimp.Path.List.InterestCategory {
    public var interests: Mailchimp.Path.List.InterestCategory.Interests { .init(contract: contract, listId: listId, interestCategoryId: interestCategoryId) }
}

extension Mailchimp.Path.List.InterestCategory.Interests {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.InterestCategories.Interests.Reply.List {
        try await self.contract.lists.interestCategories.interests.list(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            MailchimpContracts3.Lists.InterestCategories.Interests.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(name: String, displayOrder: Int64? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Interest {
        try await self.contract.lists.interestCategories.interests.create(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            MailchimpContracts3.Lists.InterestCategories.Interests.Request.Create(name: name, displayOrder: displayOrder)
        )
    }
}
