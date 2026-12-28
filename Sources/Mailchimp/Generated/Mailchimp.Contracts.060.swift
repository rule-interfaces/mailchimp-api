public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting {
    public struct Surveys: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.Reporting {
    public var surveys: Mailchimp.Path.Reporting.Surveys { .init(contract: contract) }
}

extension Mailchimp.Path.Reporting.Surveys {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.Surveys.Reply.List {
        try await self.contract.reporting.surveys.list(MailchimpContracts3.Reporting.Surveys.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }
}
