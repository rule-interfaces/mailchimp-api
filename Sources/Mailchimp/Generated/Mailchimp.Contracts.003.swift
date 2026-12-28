public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct AccountExports: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var accountExports: Mailchimp.Path.AccountExports { .init(contract: contract) }
}

extension Mailchimp.Path.AccountExports {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.List {
        try await self.contract.accountExports.list(MailchimpContracts1.AccountExports.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(
        includeStages: [MailchimpContracts1.AccountExports.Request.Create.IncludeStages],
        sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.AccountExports.Reply.Create {
        try await self.contract.accountExports.create(MailchimpContracts1.AccountExports.Request.Create(includeStages: includeStages, sinceTimestamp: sinceTimestamp))
    }
}
