public import JSON
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct Surveys: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var surveys: Mailchimp.Path.List.Surveys { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.Surveys {
    public func get() async throws(Mailchimp.Failure) -> JSON { try await self.contract.lists.surveys.get(listId: self.listId) }

    public func create(title: String? = nil, sections: [Mailchimp.SurveySectionRequest]? = nil) async throws(Mailchimp.Failure) -> JSON {
        try await self.contract.lists.surveys.create(listId: self.listId, MailchimpContracts3.Lists.Surveys.Request.Create(title: title, sections: sections))
    }
}
