public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Reports: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var reports: Mailchimp.Path.Reports { .init(contract: contract) }
}

extension Mailchimp.Path.Reports {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: MailchimpContracts4.Reports.Request.ListQuery.TypeValue? = nil,
        beforeSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceSendTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts4.Reports.Reply.List {
        try await self.contract.reports.list(
            MailchimpContracts4.Reports.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                type: type,
                beforeSendTime: beforeSendTime,
                sinceSendTime: sinceSendTime
            )
        )
    }
}
