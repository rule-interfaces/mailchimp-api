public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting.Survey {
    public struct Response: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
        package let responseId: String
    }
}

extension Mailchimp.Path.Reporting.Survey {
    public func response(_ responseId: String) -> Mailchimp.Path.Reporting.Survey.Response { .init(contract: contract, surveyId: surveyId, responseId: responseId) }
}

extension Mailchimp.Path.Reporting.Survey.Response {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Responses.Reply.Get {
        try await self.contract.reporting.surveys.responses.get(surveyId: self.surveyId, responseId: self.responseId)
    }
}
