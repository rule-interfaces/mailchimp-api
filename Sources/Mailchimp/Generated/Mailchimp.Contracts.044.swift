public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct PromoRule: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let promoRuleId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func promoRule(_ promoRuleId: String) -> Mailchimp.Path.Ecommerce.Store.PromoRule { .init(contract: contract, storeId: storeId, promoRuleId: promoRuleId) }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRule {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule {
        try await self.contract.ecommerce.stores.promoRules.get(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        amount: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Amount? = nil,
        createdAtForeign: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        endsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.EndsAt? = nil,
        id: String? = nil,
        startsAt: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.StartsAt? = nil,
        target: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.Target? = nil,
        title: String? = nil,
        type: MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update.TypeValue? = nil,
        updatedAtForeign: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoRule {
        try await self.contract.ecommerce.stores.promoRules.update(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.Request.Update(
                amount: amount,
                createdAtForeign: createdAtForeign,
                description: description,
                enabled: enabled,
                endsAt: endsAt,
                id: id,
                startsAt: startsAt,
                target: target,
                title: title,
                type: type,
                updatedAtForeign: updatedAtForeign
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.promoRules.delete(storeId: self.storeId, promoRuleId: self.promoRuleId) }
}
