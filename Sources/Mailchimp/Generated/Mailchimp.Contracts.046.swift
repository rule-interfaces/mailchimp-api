public import Form
import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.PromoRule {
    public struct PromoCode: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let promoRuleId: String
        package let promoCodeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRule {
    public func promoCode(_ promoCodeId: String) -> Mailchimp.Path.Ecommerce.Store.PromoRule.PromoCode {
        .init(contract: contract, storeId: storeId, promoRuleId: promoRuleId, promoCodeId: promoCodeId)
    }
}

extension Mailchimp.Path.Ecommerce.Store.PromoRule.PromoCode {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode {
        try await self.contract.ecommerce.stores.promoRules.promoCodes.get(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            promoCodeId: self.promoCodeId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        code: String? = nil,
        createdAtForeign: String? = nil,
        enabled: Bool? = nil,
        id: String? = nil,
        redemptionUrl: String? = nil,
        updatedAtForeign: String? = nil,
        usageCount: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommercePromoCode {
        try await self.contract.ecommerce.stores.promoRules.promoCodes.update(
            storeId: self.storeId,
            promoRuleId: self.promoRuleId,
            promoCodeId: self.promoCodeId,
            MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Request.Update(
                code: code,
                createdAtForeign: createdAtForeign,
                enabled: enabled,
                id: id,
                redemptionUrl: redemptionUrl,
                updatedAtForeign: updatedAtForeign,
                usageCount: usageCount
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) {
        try await self.contract.ecommerce.stores.promoRules.promoCodes.delete(storeId: self.storeId, promoRuleId: self.promoRuleId, promoCodeId: self.promoCodeId)
    }
}
