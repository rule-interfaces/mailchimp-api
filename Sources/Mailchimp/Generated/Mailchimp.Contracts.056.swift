public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Ping: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var ping: Mailchimp.Path.Ping { .init(contract: contract) }
}

extension Mailchimp.Path.Ping {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts3.Ping.Reply.Get { try await self.contract.ping.get() }
}
