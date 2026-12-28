public import Form
import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct AbuseReport: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let reportId: String
    }
}

extension Mailchimp.Path.List {
    public func abuseReport(_ reportId: String) -> Mailchimp.Path.List.AbuseReport { .init(contract: contract, listId: listId, reportId: reportId) }
}

extension Mailchimp.Path.List.AbuseReport {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ListsAbuseReports {
        try await self.contract.lists.abuseReports.get(
            listId: self.listId,
            reportId: self.reportId,
            MailchimpContracts3.Lists.AbuseReports.Request.GetQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }
}
