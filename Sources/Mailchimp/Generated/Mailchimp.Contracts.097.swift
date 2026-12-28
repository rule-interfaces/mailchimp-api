public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Workflow {
    public struct Email: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
    }
}

extension Mailchimp.Path.Workflow {
    public func email(_ workflowEmailId: String) -> Mailchimp.Path.Workflow.Email { .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId) }
}

extension Mailchimp.Path.Workflow.Email {
    public func get() async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflowEmail {
        try await self.contract.automations.emails.get(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId)
    }

    public func update(
        delay: MailchimpContracts1.Automations.Emails.Request.Update.Delay? = nil,
        settings: MailchimpContracts1.Automations.Emails.Request.Update.Settings? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflowEmail {
        try await self.contract.automations.emails.update(
            workflowId: self.workflowId,
            workflowEmailId: self.workflowEmailId,
            MailchimpContracts1.Automations.Emails.Request.Update(delay: delay, settings: settings)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.automations.emails.delete(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId) }
}
