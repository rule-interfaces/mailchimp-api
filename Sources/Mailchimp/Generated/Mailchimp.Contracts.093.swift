import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Actions {
    public struct PauseAllEmails: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow.Actions {
    public var pauseAllEmails: Mailchimp.Path.Workflow.Actions.PauseAllEmails { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow.Actions.PauseAllEmails {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.automations.actions.pauseAllEmails.create(workflowId: self.workflowId) }
}
