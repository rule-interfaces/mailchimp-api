public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path {
    public struct Conversation: Sendable {
        package let contract: MailchimpContracts.API
        package let conversationId: String
    }
}

extension Mailchimp.Path {
    public func conversation(_ conversationId: String) -> Mailchimp.Path.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension Mailchimp.Path.Conversation {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.Conversation {
        try await self.contract.conversations.get(conversationId: self.conversationId, MailchimpContracts1.Conversations.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }
}
