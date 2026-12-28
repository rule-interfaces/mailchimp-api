public import Mailchimp_Publications

extension Mailchimp.Path.Workflow {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow {
    public var actions: Mailchimp.Path.Workflow.Actions { .init(contract: contract, workflowId: workflowId) }
}
