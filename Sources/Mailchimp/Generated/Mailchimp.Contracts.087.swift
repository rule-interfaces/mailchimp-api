public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Segment {
    public struct Snapshot: Sendable {
        package let contract: MailchimpContracts.API
        package let segmentId: String
        package let snapshotId: String
    }
}

extension Mailchimp.Path.Segment {
    public func snapshot(_ snapshotId: String) -> Mailchimp.Path.Segment.Snapshot { .init(contract: contract, segmentId: segmentId, snapshotId: snapshotId) }
}

extension Mailchimp.Path.Segment.Snapshot {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Snapshots.Reply.Get {
        try await self.contract.segments.snapshots.get(segmentId: self.segmentId, snapshotId: self.snapshotId)
    }
}
