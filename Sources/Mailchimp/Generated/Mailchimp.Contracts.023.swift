public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Ecommerce: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var ecommerce: Mailchimp.Path.Ecommerce { .init(contract: contract) }
}

extension Mailchimp.Path.Ecommerce {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Reply.Get { try await self.contract.ecommerce.get() }
}
