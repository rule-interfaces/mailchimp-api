public import Coder
public import Email
import Email_Form
public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List.Segment {
    public struct Members: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let segmentId: String
    }
}

extension Mailchimp.Path.List.Segment {
    public var members: Mailchimp.Path.List.Segment.Members { .init(contract: contract, listId: listId, segmentId: segmentId) }
}

extension Mailchimp.Path.List.Segment.Members {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        includeCleaned: Bool? = nil,
        includeTransactional: Bool? = nil,
        includeUnsubscribed: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.Segments.Members.Reply.List {
        try await self.contract.lists.segments.members.list(
            listId: self.listId,
            segmentId: self.segmentId,
            MailchimpContracts3.Lists.Segments.Members.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                includeCleaned: includeCleaned,
                includeTransactional: includeTransactional,
                includeUnsubscribed: includeUnsubscribed
            )
        )
    }

    public func create(emailAddress: Coder::Coder.Text<Email::Email.Address>) async throws(Mailchimp.Failure) -> Mailchimp.ListsSegmentsMembers {
        try await self.contract.lists.segments.members.create(listId: self.listId, segmentId: self.segmentId, MailchimpContracts3.Lists.Segments.Members.Request.Create(emailAddress: emailAddress))
    }
}
