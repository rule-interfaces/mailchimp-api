public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting {
    public struct Survey: Sendable {
        package let contract: MailchimpContracts.API
        package let surveyId: String
    }
}

extension Mailchimp.Path.Reporting {
    public func survey(_ surveyId: String) -> Mailchimp.Path.Reporting.Survey { .init(contract: contract, surveyId: surveyId) }
}

extension Mailchimp.Path.Reporting.Survey {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Reply.Get {
        try await self.contract.reporting.surveys.get(surveyId: self.surveyId, MailchimpContracts3.Reporting.Surveys.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
