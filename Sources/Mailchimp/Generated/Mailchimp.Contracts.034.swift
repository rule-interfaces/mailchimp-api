public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Cart {
    public struct Line: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let cartId: String
        package let lineId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Cart {
    public func line(_ lineId: String) -> Mailchimp.Path.Ecommerce.Store.Cart.Line { .init(contract: contract, storeId: storeId, cartId: cartId, lineId: lineId) }
}

extension Mailchimp.Path.Ecommerce.Store.Cart.Line {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem {
        try await self.contract.ecommerce.stores.carts.lines.get(
            storeId: self.storeId,
            cartId: self.cartId,
            lineId: self.lineId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update.Price? = nil,
        productId: String? = nil,
        productVariantId: String? = nil,
        quantity: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem {
        try await self.contract.ecommerce.stores.carts.lines.update(
            storeId: self.storeId,
            cartId: self.cartId,
            lineId: self.lineId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Update(price: price, productId: productId, productVariantId: productVariantId, quantity: quantity)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.carts.lines.delete(storeId: self.storeId, cartId: self.cartId, lineId: self.lineId) }
}
