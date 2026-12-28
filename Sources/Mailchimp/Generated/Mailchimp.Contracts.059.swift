public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Reporting {
    public struct LandingPages: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.Reporting {
    public var landingPages: Mailchimp.Path.Reporting.LandingPages { .init(contract: contract) }
}

extension Mailchimp.Path.Reporting.LandingPages {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Reporting.LandingPages.Reply.List {
        try await self.contract.reporting.landingPages.list(MailchimpContracts3.Reporting.LandingPages.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }
}
