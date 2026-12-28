import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow {
    public struct Subscriber: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Workflow {
    public func subscriber(_ subscriberHash: String) -> Mailchimp.Path.Workflow.Subscriber { .init(contract: contract, workflowId: workflowId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.Workflow.Subscriber {
    public func get() async throws(Mailchimp.Failure) -> Mailchimp.SubscriberRemovedFromAutomationWorkflow {
        try await self.contract.automations.removedSubscribers.get(workflowId: self.workflowId, subscriberHash: self.subscriberHash)
    }
}
