public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Conversation {
    public struct Messages: Sendable {
        package let contract: MailchimpContracts.API
        package let conversationId: String
    }
}

extension Mailchimp.Path.Conversation {
    public var messages: Mailchimp.Path.Conversation.Messages { .init(contract: contract, conversationId: conversationId) }
}

extension Mailchimp.Path.Conversation.Messages {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        isRead: MailchimpContracts1.Conversations.Messages.Request.ListQuery.IsRead? = nil,
        beforeTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sinceTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Conversations.Messages.Reply.List {
        try await self.contract.conversations.messages.list(
            conversationId: self.conversationId,
            MailchimpContracts1.Conversations.Messages.Request.ListQuery(fields: fields, excludeFields: excludeFields, isRead: isRead, beforeTimestamp: beforeTimestamp, sinceTimestamp: sinceTimestamp)
        )
    }
}
