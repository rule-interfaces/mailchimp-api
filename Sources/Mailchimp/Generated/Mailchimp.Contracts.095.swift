public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Workflow {
    public struct Emails: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path.Workflow {
    public var emails: Mailchimp.Path.Workflow.Emails { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow.Emails {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts1.Automations.Emails.Reply.List { try await self.contract.automations.emails.list(workflowId: self.workflowId) }
}
