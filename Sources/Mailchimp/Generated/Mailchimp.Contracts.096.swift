public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow {
    public struct RemovedSubscribers: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow {
    public var removedSubscribers: Mailchimp.Path.Workflow.RemovedSubscribers { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow.RemovedSubscribers {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.RemovedSubscribers.Reply.List {
        try await self.contract.automations.removedSubscribers.list(workflowId: self.workflowId)
    }

    public func create(emailAddress: String) async throws(Mailchimp.Failure) -> Mailchimp.SubscriberRemovedFromAutomationWorkflow {
        try await self.contract.automations.removedSubscribers.create(workflowId: self.workflowId, MailchimpContracts1.Automations.RemovedSubscribers.Request.Create(emailAddress: emailAddress))
    }
}
