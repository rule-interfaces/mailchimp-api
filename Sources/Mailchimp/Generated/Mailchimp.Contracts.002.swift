public import Form
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp {
    public struct Path: Sendable {
        package let contract: MailchimpContracts.API

        public init(_ api: MailchimpContracts.API) { contract = api }
    }
}

extension Mailchimp.Path {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts.API.Reply.Get {
        try await self.contract.get(MailchimpContracts.API.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
