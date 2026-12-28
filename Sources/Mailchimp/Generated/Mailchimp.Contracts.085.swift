public import HTTP
public import HTTP_Router_Reply
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Segment {
    public struct Snapshots: Sendable {
        package let contract: MailchimpContracts.API
        package let segmentId: String
    }
}

extension Mailchimp.Path.Segment {
    public var snapshots: Mailchimp.Path.Segment.Snapshots { .init(contract: contract, segmentId: segmentId) }
}

extension Mailchimp.Path.Segment.Snapshots {
    public func create() async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Snapshots.Reply.Create { try await self.contract.segments.snapshots.create(segmentId: self.segmentId).body }

    public func createReply() async throws(Mailchimp.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MailchimpContracts1.Segments.Snapshots.Reply.Create> {
        try await self.contract.segments.snapshots.create(segmentId: self.segmentId)
    }
}
