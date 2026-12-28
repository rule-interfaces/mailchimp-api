public import JSON
public import Mailchimp
import Mailchimp_API_Contracts_3
public import Mailchimp_API_Types

extension Mailchimp.Path.List.Survey.Actions {
    public struct Publish: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let surveyId: String
    }
}

extension Mailchimp.Path.List.Survey.Actions {
    public var publish: Mailchimp.Path.List.Survey.Actions.Publish { .init(contract: contract, listId: listId, surveyId: surveyId) }
}

extension Mailchimp.Path.List.Survey.Actions.Publish {
    public func create() async throws(Mailchimp.Failure) -> JSON { try await self.contract.lists.surveys.actions.publish.create(listId: self.listId, surveyId: self.surveyId) }
}
