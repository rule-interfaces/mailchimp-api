public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct AuthorizedApp: Sendable {
        package let contract: MailchimpContracts.API
        package let appId: String
    }
}

extension Mailchimp.Path {
    public func authorizedApp(_ appId: String) -> Mailchimp.Path.AuthorizedApp { .init(contract: contract, appId: appId) }
}

extension Mailchimp.Path.AuthorizedApp {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.AuthorizedApps.Reply.Get {
        try await self.contract.authorizedApps.get(appId: self.appId, MailchimpContracts1.AuthorizedApps.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
