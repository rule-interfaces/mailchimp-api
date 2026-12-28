public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.Survey {
    public struct Question: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
        package let questionId: String
    }
}

extension Mailchimp.Path.Reporting.Survey {
    public func question(_ questionId: String) -> Mailchimp.Path.Reporting.Survey.Question { .init(contract: contract, surveyId: surveyId, questionId: questionId) }
}

extension Mailchimp.Path.Reporting.Survey.Question {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.SurveyQuestionReport {
        try await self.contract.reporting.surveys.questions.get(
            surveyId: self.surveyId,
            questionId: self.questionId,
            MailchimpContracts3.Reporting.Surveys.Questions.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
