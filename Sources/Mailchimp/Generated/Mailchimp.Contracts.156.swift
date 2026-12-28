public import Mailchimp_Publications

extension Mailchimp.Path.List.Member {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member {
    public var actions: Mailchimp.Path.List.Member.Actions { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}
