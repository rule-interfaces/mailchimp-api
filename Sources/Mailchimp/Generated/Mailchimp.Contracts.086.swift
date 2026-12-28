public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Segment {
    public struct Count: Sendable {
        package let contract: MailchimpContracts.API
        package let segmentId: String
    }
}

extension Mailchimp.Path.Segment {
    public var count: Mailchimp.Path.Segment.Count { .init(contract: contract, segmentId: segmentId) }
}

extension Mailchimp.Path.Segment.Count {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Count.Reply.Get { try await self.contract.segments.count.get(segmentId: self.segmentId) }
}
