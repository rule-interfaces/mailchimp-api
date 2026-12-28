public import Form
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct SearchCampaigns: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var searchCampaigns: Mailchimp.Path.SearchCampaigns { .init(contract: contract) }
}

extension Mailchimp.Path.SearchCampaigns {
    public func list(
        query: String,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.SearchCampaigns.Reply.List {
        try await self.contract.searchCampaigns.list(MailchimpContracts4.SearchCampaigns.Request.ListQuery(query: query, fields: fields, excludeFields: excludeFields))
    }
}
