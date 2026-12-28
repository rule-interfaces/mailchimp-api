import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Email.Actions {
    public struct Start: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
    }
}

extension Mailchimp.Path.Workflow.Email.Actions {
    public var start: Mailchimp.Path.Workflow.Email.Actions.Start { .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId) }
}

extension Mailchimp.Path.Workflow.Email.Actions.Start {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.automations.emails.actions.start.create(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId) }
}
