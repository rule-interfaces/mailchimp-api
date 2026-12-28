import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Email {
    public struct Subscriber: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.Workflow.Email {
    public func subscriber(_ subscriberHash: String) -> Mailchimp.Path.Workflow.Email.Subscriber {
        .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId, subscriberHash: subscriberHash)
    }
}

extension Mailchimp.Path.Workflow.Email.Subscriber {
    public func get() async throws(Mailchimp.Failure) -> Mailchimp.SubscriberInAutomationQueue {
        try await self.contract.automations.emails.queue.get(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId, subscriberHash: self.subscriberHash)
    }
}
