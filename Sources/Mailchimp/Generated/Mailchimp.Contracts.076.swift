public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct VerifiedDomains: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var verifiedDomains: Mailchimp.Path.VerifiedDomains { .init(contract: contract) }
}

extension Mailchimp.Path.VerifiedDomains {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.List { try await self.contract.verifiedDomains.list() }

    public func create(verificationEmail: String) async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Reply.Create {
        try await self.contract.verifiedDomains.create(MailchimpContracts4.VerifiedDomains.Request.Create(verificationEmail: verificationEmail))
    }
}
