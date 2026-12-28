import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Actions {
    public struct StartAllEmails: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow.Actions {
    public var startAllEmails: Mailchimp.Path.Workflow.Actions.StartAllEmails { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow.Actions.StartAllEmails {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.automations.actions.startAllEmails.create(workflowId: self.workflowId) }
}
