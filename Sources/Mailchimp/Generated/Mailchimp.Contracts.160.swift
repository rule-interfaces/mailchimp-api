public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member {
    public struct Events: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var events: Mailchimp.Path.List.Member.Events { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Events {
    public func list(
        count: Int64? = nil,
        offset: Int64? = nil,
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Members.Events.Reply.List {
        try await self.contract.lists.members.events.list(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Events.Request.ListQuery(count: count, offset: offset, fields: fields, excludeFields: excludeFields)
        )
    }

    public func create(name: String, isSyncing: Bool? = nil, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, properties: [String: String]? = nil) async throws(Mailchimp.Failure) {
        try await self.contract.lists.members.events.create(
            listId: self.listId,
            subscriberHash: self.subscriberHash,
            MailchimpContracts3.Lists.Members.Events.Request.Create(name: name, isSyncing: isSyncing, occurredAt: occurredAt, properties: properties)
        )
    }
}
