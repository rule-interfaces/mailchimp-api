public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Order {
    public struct Lines: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let orderId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Order {
    public var lines: Mailchimp.Path.Ecommerce.Store.Order.Lines { .init(contract: contract, storeId: storeId, orderId: orderId) }
}

extension Mailchimp.Path.Ecommerce.Store.Order.Lines {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Reply.List {
        try await self.contract.ecommerce.stores.orders.lines.list(
            storeId: self.storeId,
            orderId: self.orderId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        id: String,
        price: MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Create.Price,
        productId: String,
        productVariantId: String,
        quantity: Int64,
        discount: MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Create.Discount? = nil,
        product: Mailchimp.EcommerceStoresOrdersPost? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrderLineItem {
        try await self.contract.ecommerce.stores.orders.lines.create(
            storeId: self.storeId,
            orderId: self.orderId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Create(
                id: id,
                price: price,
                productId: productId,
                productVariantId: productVariantId,
                quantity: quantity,
                discount: discount,
                product: product
            )
        )
    }
}
