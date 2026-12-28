public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct Reporting: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var reporting: Mailchimp.Path.Reporting { .init(contract: contract) }
}

extension Mailchimp.Path.Reporting {
    public func list() async throws(Mailchimp.Failure) -> [MailchimpContracts3.Reporting.Reply.List] { try await self.contract.reporting.list() }
}
