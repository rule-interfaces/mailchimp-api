public import Mailchimp_Publications

extension Mailchimp.Path.Workflow.Email {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
        package let workflowEmailId: String
    }
}

extension Mailchimp.Path.Workflow.Email {
    public var actions: Mailchimp.Path.Workflow.Email.Actions { .init(contract: contract, workflowId: workflowId, workflowEmailId: workflowEmailId) }
}
