public import Form
public import Mailchimp
import Mailchimp_API_Contracts_1
public import Mailchimp_API_Types
public import Mailchimp_API_Types_1

extension Mailchimp.Path {
    public struct Workflow: Sendable {
        package let contract: MailchimpContracts.API
        package let workflowId: String
    }
}

extension Mailchimp.Path {
    public func workflow(_ workflowId: String) -> Mailchimp.Path.Workflow { .init(contract: contract, workflowId: workflowId) }
}

extension Mailchimp.Path.Workflow {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.AutomationWorkflow {
        try await self.contract.automations.get(workflowId: self.workflowId, MailchimpContracts1.Automations.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
