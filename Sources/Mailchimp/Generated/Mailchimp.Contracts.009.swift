public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Automations: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var automations: Mailchimp.Path.Automations { .init(contract: contract) }
}

extension Mailchimp.Path.Automations {
    public func list(
        count: Int64? = nil,
        offset: Int64? = nil,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        beforeCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        beforeStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: MailchimpContracts1.Automations.Request.ListQuery.Status? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Reply.List {
        try await self.contract.automations.list(
            MailchimpContracts1.Automations.Request.ListQuery(
                count: count,
                offset: offset,
                fields: fields,
                excludeFields: excludeFields,
                beforeCreateTime: beforeCreateTime,
                sinceCreateTime: sinceCreateTime,
                beforeStartTime: beforeStartTime,
                sinceStartTime: sinceStartTime,
                status: status
            )
        )
    }

    public func create(
        recipients: MailchimpContracts1.Automations.Request.Create.Recipients,
        triggerSettings: MailchimpContracts1.Automations.Request.Create.TriggerSettings,
        settings: MailchimpContracts1.Automations.Request.Create.Settings? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflow {
        try await self.contract.automations.create(MailchimpContracts1.Automations.Request.Create(recipients: recipients, triggerSettings: triggerSettings, settings: settings))
    }
}
