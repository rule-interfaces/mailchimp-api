public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Domain: Sendable {
        package let contract: MailchimpContracts.API
        package let domainName: String
    }
}

extension Mailchimp.Path {
    public func domain(_ domainName: String) -> Mailchimp.Path.Domain { .init(contract: contract, domainName: domainName) }
}

extension Mailchimp.Path.Domain {
    public func get() async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.Get { try await self.contract.verifiedDomains.get(domainName: self.domainName) }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.verifiedDomains.delete(domainName: self.domainName) }
}
