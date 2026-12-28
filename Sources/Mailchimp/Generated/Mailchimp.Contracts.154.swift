public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List.InterestCategory {
    public struct Interest: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let interestCategoryId: String
        package let interestId: String
    }
}

extension Mailchimp.Path.List.InterestCategory {
    public func interest(_ interestId: String) -> Mailchimp.Path.List.InterestCategory.Interest {
        .init(contract: contract, listId: listId, interestCategoryId: interestCategoryId, interestId: interestId)
    }
}

extension Mailchimp.Path.List.InterestCategory.Interest {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Interest {
        try await self.contract.lists.interestCategories.interests.get(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            interestId: self.interestId,
            MailchimpContracts3.Lists.InterestCategories.Interests.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(displayOrder: Int64? = nil, name: String? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Interest {
        try await self.contract.lists.interestCategories.interests.update(
            listId: self.listId,
            interestCategoryId: self.interestCategoryId,
            interestId: self.interestId,
            MailchimpContracts3.Lists.InterestCategories.Interests.Request.Update(displayOrder: displayOrder, name: name)
        )
    }

    public func delete() async throws(Mailchimp.Failure) {
        try await self.contract.lists.interestCategories.interests.delete(listId: self.listId, interestCategoryId: self.interestCategoryId, interestId: self.interestId)
    }
}
