public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.List {
    public struct SignupForms: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var signupForms: Mailchimp.Path.List.SignupForms { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.SignupForms {
    public func list() async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.SignupForms.Reply.List { try await self.contract.lists.signupForms.list(listId: self.listId) }

    public func create(
        contents: [MailchimpContracts3.Lists.SignupForms.Request.Create.Contents]? = nil,
        header: MailchimpContracts3.Lists.SignupForms.Request.Create.Header? = nil,
        styles: [MailchimpContracts3.Lists.SignupForms.Request.Create.Styles]? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.SignupForm {
        try await self.contract.lists.signupForms.create(listId: self.listId, MailchimpContracts3.Lists.SignupForms.Request.Create(contents: contents, header: header, styles: styles))
    }
}
