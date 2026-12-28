public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct Month: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let month: String
    }
}

extension Mailchimp.Path.List {
    public func month(_ month: String) -> Mailchimp.Path.List.Month { .init(contract: contract, listId: listId, month: month) }
}

extension Mailchimp.Path.List.Month {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.GrowthHistory {
        try await self.contract.lists.growthHistory.get(listId: self.listId, month: self.month, MailchimpContracts3.Lists.GrowthHistory.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
