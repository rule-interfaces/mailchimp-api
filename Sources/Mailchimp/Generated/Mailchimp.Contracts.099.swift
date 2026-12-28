import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Email.Actions {
    public struct Pause: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
    }
}

extension Mailchimp.Path.Workflow.Email.Actions {
    public var pause: Mailchimp.Path.Workflow.Email.Actions.Pause { .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId) }
}

extension Mailchimp.Path.Workflow.Email.Actions.Pause {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.automations.emails.actions.pause.create(workflowId: self.workflowId, workflowEmailId: self.workflowEmailId) }
}
