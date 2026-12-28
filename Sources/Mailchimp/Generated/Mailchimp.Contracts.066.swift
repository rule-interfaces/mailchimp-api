public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.Survey {
    public struct Responses: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
    }
}

extension Mailchimp.Path.Reporting.Survey {
    public var responses: Mailchimp.Path.Reporting.Survey.Responses { .init(contract: contract, surveyId: surveyId) }
}

extension Mailchimp.Path.Reporting.Survey.Responses {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        answeredQuestion: Int64? = nil,
        choseAnswer: String? = nil,
        respondentFamiliarityIs: MailchimpContracts3.Reporting.Surveys.Responses.Request.ListQuery.RespondentFamiliarityIs? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Responses.Reply.List {
        try await self.contract.reporting.surveys.responses.list(
            surveyId: self.surveyId,
            MailchimpContracts3.Reporting.Surveys.Responses.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                answeredQuestion: answeredQuestion,
                choseAnswer: choseAnswer,
                respondentFamiliarityIs: respondentFamiliarityIs
            )
        )
    }
}
