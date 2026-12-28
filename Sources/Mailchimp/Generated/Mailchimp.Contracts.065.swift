public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.Survey {
    public struct Questions: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
    }
}

extension Mailchimp.Path.Reporting.Survey {
    public var questions: Mailchimp.Path.Reporting.Survey.Questions { .init(contract: contract, surveyId: surveyId) }
}

extension Mailchimp.Path.Reporting.Survey.Questions {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Questions.Reply.List {
        try await self.contract.reporting.surveys.questions.list(
            surveyId: self.surveyId,
            MailchimpContracts3.Reporting.Surveys.Questions.Request.ListQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
