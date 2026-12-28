public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct PromoRules: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public var promoRules: Mailchimp.Path.Ecommerce.Store.PromoRules { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRules {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.PromoRules.Reply.List {
        try await self.contract.ecommerce.stores.promoRules.list(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Amount,
        description: String,
        id: String,
        target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.Target,
        type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.TypeValue,
        createdAtForeign: String? = nil,
        enabled: Bool? = nil,
        endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.EndsAt? = nil,
        startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create.StartsAt? = nil,
        title: String? = nil,
        updatedAtForeign: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule {
        try await self.contract.ecommerce.stores.promoRules.create(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Create(
                amount: amount,
                description: description,
                id: id,
                target: target,
                type: type,
                createdAtForeign: createdAtForeign,
                enabled: enabled,
                endsAt: endsAt,
                startsAt: startsAt,
                title: title,
                updatedAtForeign: updatedAtForeign
            )
        )
    }
}
