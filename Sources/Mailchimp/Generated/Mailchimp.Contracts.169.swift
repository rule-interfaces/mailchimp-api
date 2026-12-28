public import JSON
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct Survey: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let surveyId: String
    }
}

extension Mailchimp.Path.List {
    public func survey(_ surveyId: String) -> Mailchimp.Path.List.Survey { .init(contract: contract, listId: listId, surveyId: surveyId) }
}

extension Mailchimp.Path.List.Survey {
    public func get() async throws(Mailchimp.Failure) -> JSON { try await self.contract.lists.surveys.get(listId: self.listId, surveyId: self.surveyId) }

    public func update(title: String? = nil, isPipedToInbox: Bool? = nil, sections: [Mailchimp.SurveySectionRequest]? = nil) async throws(Mailchimp.Failure) -> JSON {
        try await self.contract.lists.surveys.update(
            listId: self.listId,
            surveyId: self.surveyId,
            MailchimpContracts3.Lists.Surveys.Request.Update(title: title, isPipedToInbox: isPipedToInbox, sections: sections)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.surveys.delete(listId: self.listId, surveyId: self.surveyId) }
}
