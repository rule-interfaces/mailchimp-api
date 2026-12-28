public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Report {
    public struct Eepurl: Sendable {
        package let contract: MailchimpContracts.API
        package let campaignId: String
    }
}

extension Mailchimp.Path.Report {
    public var eepurl: Mailchimp.Path.Report.Eepurl { .init(contract: contract, campaignId: campaignId) }
}

extension Mailchimp.Path.Report.Eepurl {
    public func list(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Eepurl.Reply.List {
        try await self.contract.reports.eepurl.list(campaignId: self.campaignId, MailchimpContracts4.Reports.Eepurl.Request.ListQuery(fields: fields, excludeFields: excludeFields))
    }
}
