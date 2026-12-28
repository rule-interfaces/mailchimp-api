import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow.Actions {
    public struct Archive: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow.Actions {
    public var archive: Mailchimp.Path.Workflow.Actions.Archive { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow.Actions.Archive {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.automations.actions.archive.create(workflowId: self.workflowId) }
}
