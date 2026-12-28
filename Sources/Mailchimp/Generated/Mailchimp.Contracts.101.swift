public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Email {
    public struct Queue: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
    }
}

extension Mailchimp.Path.Workflow.Email {
    public var queue: Mailchimp.Path.Workflow.Email.Queue { .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId) }
}

extension Mailchimp.Path.Workflow.Email.Queue {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Emails.Queue.Reply.List {
        try await self.contract.automations.emails.queue.list(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId)
    }

    public func create(emailAddress: String) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberInAutomationQueue {
        try await self.contract.automations.emails.queue.create(
            workflowId: self.workflowId,
            workflowEmailId: self.workflowEmailId,
            MailchimpContracts1.Automations.Emails.Queue.Request.Create(emailAddress: emailAddress)
        )
    }
}
