public import Mailchimp_Contracts_4
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Domain.Actions {
    public struct Verify: Sendable {
        package let contract: MailchimpContracts.API
        package let domainName: String
    }
}

extension Mailchimp.Path.Domain.Actions {
    public var verify: Mailchimp.Path.Domain.Actions.Verify { .init(contract: contract, domainName: domainName) }
}

extension Mailchimp.Path.Domain.Actions.Verify {
    public func create(code: String) async throws(Mailchimp.Failure) -> MailchimpContracts4.VerifiedDomains.Actions.Verify.Reply.Create {
        try await self.contract.verifiedDomains.actions.verify.create(domainName: self.domainName, MailchimpContracts4.VerifiedDomains.Actions.Verify.Request.Create(code: code))
    }
}
