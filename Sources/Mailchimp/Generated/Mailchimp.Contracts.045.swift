public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.PromoRule {
    public struct PromoCodes: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let promoRuleId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRule {
    public var promoCodes: Mailchimp.Path.Ecommerce.Store.PromoRule.PromoCodes { .init(contract: contract, storeId: storeId, promoRuleId: promoRuleId) }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRule.PromoCodes {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Reply.List {
        try await self.contract.ecommerce.stores.promoRules.promoCodes.list(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        code: String,
        id: String,
        redemptionUrl: String,
        createdAtForeign: String? = nil,
        enabled: Bool? = nil,
        updatedAtForeign: String? = nil,
        usageCount: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode {
        try await self.contract.ecommerce.stores.promoRules.promoCodes.create(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Create(
                code: code,
                id: id,
                redemptionUrl: redemptionUrl,
                createdAtForeign: createdAtForeign,
                enabled: enabled,
                updatedAtForeign: updatedAtForeign,
                usageCount: usageCount
            )
        )
    }
}
