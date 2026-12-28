public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Cart {
    public struct Lines: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let cartId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Cart {
    public var lines: Mailchimp.Path.Ecommerce.Store.Cart.Lines { .init(contract: contract, storeId: storeId, cartId: cartId) }
}

extension Mailchimp.Path.Ecommerce.Store.Cart.Lines {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Reply.List {
        try await self.contract.ecommerce.stores.carts.lines.list(
            storeId: self.storeId,
            cartId: self.cartId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        id: String,
        price: MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create.Price,
        productId: String,
        productVariantId: String,
        quantity: Int64
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCartLineItem {
        try await self.contract.ecommerce.stores.carts.lines.create(
            storeId: self.storeId,
            cartId: self.cartId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Request.Create(id: id, price: price, productId: productId, productVariantId: productVariantId, quantity: quantity)
        )
    }
}
