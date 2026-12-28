public import Mailchimp_Publications

extension Mailchimp.Path.List.Survey {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let surveyId: String
    }
}

extension Mailchimp.Path.List.Survey {
    public var actions: Mailchimp.Path.List.Survey.Actions { .init(contract: contract, listId: listId, surveyId: surveyId) }
}
