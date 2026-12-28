import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Survey.Actions {
    public struct CreateEmail: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let surveyId: String
    }
}

extension Mailchimp.Path.List.Survey.Actions {
    public var createEmail: Mailchimp.Path.List.Survey.Actions.CreateEmail { .init(contract: contract, listId: listId, surveyId: surveyId) }
}

extension Mailchimp.Path.List.Survey.Actions.CreateEmail {
    public func create() async throws(Mailchimp.Failure) -> Mailchimp.Campaign { try await self.contract.lists.surveys.actions.createEmail.create(listId: self.listId, surveyId: self.surveyId) }
}
