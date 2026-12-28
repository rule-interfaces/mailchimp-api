public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path {
    public struct FileManager: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path {
    public var fileManager: Mailchimp.Path.FileManager { .init(contract: contract) }
}

extension Mailchimp.Path.FileManager {
    public func list() async throws(Mailchimp.Failure) -> [MailchimpContracts2.FileManager.Reply.List] { try await self.contract.fileManager.list() }
}
