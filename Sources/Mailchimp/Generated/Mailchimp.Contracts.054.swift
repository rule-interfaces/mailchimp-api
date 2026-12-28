public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path {
    public struct LandingPages: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var landingPages: Mailchimp.Path.LandingPages { .init(contract: contract) }
}

extension Mailchimp.Path.LandingPages {
    public func list(
        sortDir: MailchimpContracts2.LandingPages.Request.ListQuery.SortDir? = nil,
        sortField: MailchimpContracts2.LandingPages.Request.ListQuery.SortField? = nil,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.LandingPages.Reply.List {
        try await self.contract.landingPages.list(
            MailchimpContracts2.LandingPages.Request.ListQuery(sortDir: sortDir, sortField: sortField, fields: fields, excludeFields: excludeFields, count: count)
        )
    }

    public func create(
        _ query: MailchimpContracts2.LandingPages.Request.CreateQuery,
        _ request: MailchimpContracts2.LandingPages.Request.Create
    ) async throws(Mailchimp.Failure) -> Mailchimp.LandingPage {
        try await self.contract.landingPages.create(query, request)
    }
}
