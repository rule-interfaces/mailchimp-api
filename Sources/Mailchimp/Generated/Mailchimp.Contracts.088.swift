public import Form
public import HTTP
public import HTTP_Router_Reply
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Segment.Snapshot {
    public struct Members: Sendable {
        package let contract: MailchimpContracts.API
        package let segmentId: String
        package let snapshotId: String
    }
}

extension Mailchimp.Path.Segment.Snapshot {
    public var members: Mailchimp.Path.Segment.Snapshot.Members { .init(contract: contract, segmentId: segmentId, snapshotId: snapshotId) }
}

extension Mailchimp.Path.Segment.Snapshot.Members {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply {
        try await self.contract.segments.snapshots.members.list(
            segmentId: self.segmentId,
            snapshotId: self.snapshotId,
            MailchimpContracts1.Segments.Snapshots.Members.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, limit: limit, cursor: cursor)
        ).body
    }

    public func listReply(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Mailchimp.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MailchimpContracts1.Segments.Snapshots.Members.Reply.ListReply> {
        try await self.contract.segments.snapshots.members.list(
            segmentId: self.segmentId,
            snapshotId: self.snapshotId,
            MailchimpContracts1.Segments.Snapshots.Members.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, limit: limit, cursor: cursor)
        )
    }
}
