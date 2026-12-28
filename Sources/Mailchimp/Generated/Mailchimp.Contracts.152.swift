public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct InterestCategory: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let interestCategoryId: String
    }
}

extension Mailchimp.Path.List {
    public func interestCategory(_ interestCategoryId: String) -> Mailchimp.Path.List.InterestCategory { .init(contract: contract, listId: listId, interestCategoryId: interestCategoryId) }
}

extension Mailchimp.Path.List.InterestCategory {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory {
        try await self.contract.lists.interestCategories.get(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            MailchimpContracts3.Lists.InterestCategories.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        displayOrder: Int64? = nil,
        title: String? = nil,
        type: MailchimpContracts3.Lists.InterestCategories.Request.Update.TypeValue? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.InterestCategory {
        try await self.contract.lists.interestCategories.update(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            MailchimpContracts3.Lists.InterestCategories.Request.Update(displayOrder: displayOrder, title: title, type: type)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.interestCategories.delete(listId: self.listId, interestCategoryId: self.interestCategoryId) }
}
