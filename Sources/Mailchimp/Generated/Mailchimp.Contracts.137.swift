public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct AbuseReports: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var abuseReports: Mailchimp.Path.List.AbuseReports { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.AbuseReports {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.AbuseReports.Reply.List {
        try await self.contract.lists.abuseReports.list(
            listId: self.listId,
            MailchimpContracts3.Lists.AbuseReports.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
