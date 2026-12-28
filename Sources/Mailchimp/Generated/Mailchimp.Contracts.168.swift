import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List.Segment {
    public struct Member: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let segmentId: String
        package let subscriberHash: String
    }
}

extension Mailchimp.Path.List.Segment {
    public func member(_ subscriberHash: String) -> Mailchimp.Path.List.Segment.Member { .init(contract: contract, listId: listId, segmentId: segmentId, subscriberHash: subscriberHash) }
}

extension Mailchimp.Path.List.Segment.Member {
    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.segments.members.delete(listId: self.listId, segmentId: self.segmentId, subscriberHash: self.subscriberHash) }
}
