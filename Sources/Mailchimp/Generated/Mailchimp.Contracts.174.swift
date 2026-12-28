public import JSON
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Survey.Actions {
    public struct Replicate: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let surveyId: String
    }
}

extension Mailchimp.Path.List.Survey.Actions {
    public var replicate: Mailchimp.Path.List.Survey.Actions.Replicate { .init(contract: contract, listId: listId, surveyId: surveyId) }
}

extension Mailchimp.Path.List.Survey.Actions.Replicate {
    public func create(title: String? = nil, listId: String? = nil) async throws(Mailchimp.Failure) -> JSON {
        try await self.contract.lists.surveys.actions.replicate.create(
            listId: self.listId,
            surveyId: self.surveyId,
            MailchimpContracts3.Lists.Surveys.Actions.Replicate.Request.Create(title: title, listId: listId)
        )
    }
}
