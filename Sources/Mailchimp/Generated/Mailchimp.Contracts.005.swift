public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.ActivityFeed {
    public struct ChimpChatter: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.ActivityFeed {
    public var chimpChatter: Mailchimp.Path.ActivityFeed.ChimpChatter { .init(contract: contract) }
}

extension Mailchimp.Path.ActivityFeed.ChimpChatter {
    public func list(count: Int64? = nil, offset: Int64? = nil) async throws(Mailchimp.Failure) -> MailchimpContracts1.ActivityFeed.ChimpChatter.Reply.List {
        try await self.contract.activityFeed.chimpChatter.list(MailchimpContracts1.ActivityFeed.ChimpChatter.Request.ListQuery(count: count, offset: offset))
    }
}
