public import Form
public import Mailchimp_Contracts_3
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_2

extension Mailchimp.Path.List {
    public struct MergeField: Sendable {
        package let contract: MailchimpContracts.API
        package let listId: String
        package let mergeId: String
    }
}

extension Mailchimp.Path.List {
    public func mergeField(_ mergeId: String) -> Mailchimp.Path.List.MergeField { .init(contract: contract, listId: listId, mergeId: mergeId) }
}

extension Mailchimp.Path.List.MergeField {
    public func get(excludeFields: Mailchimp.Joined<String>? = nil, fields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.MergeField {
        try await self.contract.lists.mergeFields.get(listId: self.listId, mergeId: self.mergeId, MailchimpContracts3.Lists.MergeFields.Request.GetQuery(excludeFields: excludeFields, fields: fields))
    }

    public func update(
        defaultValue: String? = nil,
        displayOrder: Int64? = nil,
        helpText: String? = nil,
        name: String? = nil,
        options: MailchimpContracts3.Lists.MergeFields.Request.Update.Options? = nil,
        public: Bool? = nil,
        required: Bool? = nil,
        tag: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.MergeField {
        try await self.contract.lists.mergeFields.update(
            listId: self.listId,
            mergeId: self.mergeId,
            MailchimpContracts3.Lists.MergeFields.Request.Update(
                defaultValue: defaultValue,
                displayOrder: displayOrder,
                helpText: helpText,
                name: name,
                options: options,
                public: `public`,
                required: required,
                tag: tag
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.lists.mergeFields.delete(listId: self.listId, mergeId: self.mergeId) }
}
