public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Cart: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let cartId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func cart(_ cartId: String) -> Mailchimp.Path.Ecommerce.Store.Cart { .init(contract: contract, storeId: storeId, cartId: cartId) }
}

extension Mailchimp.Path.Ecommerce.Store.Cart {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart {
        try await self.contract.ecommerce.stores.carts.get(
            storeId: self.storeId,
            cartId: self.cartId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        campaignId: String? = nil,
        checkoutUrl: String? = nil,
        currencyCode: String? = nil,
        customer: Mailchimp.EcommerceStoresCartsPatch? = nil,
        id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Id? = nil,
        lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.Lines]? = nil,
        orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.OrderTotal? = nil,
        taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update.TaxTotal? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart {
        try await self.contract.ecommerce.stores.carts.update(
            storeId: self.storeId,
            cartId: self.cartId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Request.Update(
                campaignId: campaignId,
                checkoutUrl: checkoutUrl,
                currencyCode: currencyCode,
                customer: customer,
                id: id,
                lines: lines,
                orderTotal: orderTotal,
                taxTotal: taxTotal
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.carts.delete(storeId: self.storeId, cartId: self.cartId) }
}
