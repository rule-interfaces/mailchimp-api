public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct MergeFields: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
    }
}

extension Mailchimp.Path.List {
    public var mergeFields: Mailchimp.Path.List.MergeFields { .init(contract: contract, listId: listId) }
}

extension Mailchimp.Path.List.MergeFields {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        type: String? = nil,
        required: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts3.Lists.MergeFields.Reply.List {
        try await self.contract.lists.mergeFields.list(
            listId: self.listId,
            MailchimpContracts3.Lists.MergeFields.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, type: type, required: required)
        )
    }

    public func create(
        name: String,
        type: MailchimpContracts3.Lists.MergeFields.Request.Create.TypeValue,
        defaultValue: String? = nil,
        displayOrder: Int64? = nil,
        helpText: String? = nil,
        options: MailchimpContracts3.Lists.MergeFields.Request.Create.Options? = nil,
        public: Bool? = nil,
        required: Bool? = nil,
        tag: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.MergeField {
        try await self.contract.lists.mergeFields.create(
            listId: self.listId,
            MailchimpContracts3.Lists.MergeFields.Request.Create(
                name: name,
                type: type,
                defaultValue: defaultValue,
                displayOrder: displayOrder,
                helpText: helpText,
                options: options,
                public: `public`,
                required: required,
                tag: tag
            )
        )
    }
}
