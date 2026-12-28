public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.Survey.Question {
    public struct Answers: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
        package let questionId: String
    }
}

extension Mailchimp.Path.Reporting.Survey.Question {
    public var answers: Mailchimp.Path.Reporting.Survey.Question.Answers { .init(contract: contract, surveyId: surveyId, questionId: questionId) }
}

extension Mailchimp.Path.Reporting.Survey.Question.Answers {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        respondentFamiliarityIs: MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery.RespondentFamiliarityIs? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Questions.Answers.Reply.List {
        try await self.contract.reporting.surveys.questions.answers.list(
            surveyId: self.surveyId,
            questionId: self.questionId,
            MailchimpContracts3.Reporting.Surveys.Questions.Answers.Request.ListQuery(fields: fields, excludeFields: excludeFields, respondentFamiliarityIs: respondentFamiliarityIs)
        )
    }
}
