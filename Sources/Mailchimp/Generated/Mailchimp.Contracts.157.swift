import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Member.Actions {
    public struct DeletePermanent: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Member.Actions {
    public var deletePermanent: Mailchimp.Path.List.Member.Actions.DeletePermanent { .init(contract: contract, listId: listId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Member.Actions.DeletePermanent {
    public func create() async throws(Mailchimp.Failure) { try await self.contract.lists.members.actions.deletePermanent.create(listId: self.listId, subscriberHash: self.subscriberHash) }
}
