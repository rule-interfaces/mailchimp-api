public import Form
import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Conversation {
    public struct Message: Sendable {
        package let contract: MailchimpContracts.API
        package let conversationId: String
        package let messageId: String
    }
}

extension Mailchimp.Path.Conversation {
    public func message(_ messageId: String) -> Mailchimp.Path.Conversation.Message { .init(contract: contract, conversationId: conversationId, messageId: messageId) }
}

extension Mailchimp.Path.Conversation.Message {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ConversationMessage {
        try await self.contract.conversations.messages.get(
            conversationId: self.conversationId,
            messageId: self.messageId,
            MailchimpContracts1.Conversations.Messages.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }
}
