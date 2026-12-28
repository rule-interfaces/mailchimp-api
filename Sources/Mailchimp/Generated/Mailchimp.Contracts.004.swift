public import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct ActivityFeed: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var activityFeed: Mailchimp.Path.ActivityFeed { .init(contract: contract) }
}

extension Mailchimp.Path.ActivityFeed {
    public func list() async throws(Mailchimp.Failure) -> [MailchimpContracts1.ActivityFeed.Reply.List] { try await self.contract.activityFeed.list() }
}
