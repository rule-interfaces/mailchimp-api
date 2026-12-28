public import Form
public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Segment: Sendable {
        package let contract: MailchimpContracts.API
        package let segmentId: String
    }
}

extension Mailchimp.Path {
    public func segment(_ segmentId: String) -> Mailchimp.Path.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Mailchimp.Path.Segment {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Get {
        try await self.contract.segments.get(segmentId: self.segmentId, MailchimpContracts1.Segments.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(definition: Mailchimp.SegmentDefinition? = nil, name: String? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.Segments.Reply.Update {
        try await self.contract.segments.update(segmentId: self.segmentId, MailchimpContracts1.Segments.Request.Update(definition: definition, name: name))
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.segments.delete(segmentId: self.segmentId) }
}
