public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Order {
    public struct Line: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let orderId: String
        package let lineId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Order {
    public func line(_ lineId: String) -> Mailchimp.Path.Ecommerce.Store.Order.Line { .init(contract: contract, storeId: storeId, orderId: orderId, lineId: lineId) }
}

extension Mailchimp.Path.Ecommerce.Store.Order.Line {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrderLineItem {
        try await self.contract.ecommerce.stores.orders.lines.get(
            storeId: self.storeId,
            orderId: self.orderId,
            lineId: self.lineId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        discount: MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Update.Discount? = nil,
        id: String? = nil,
        price: MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Update.Price? = nil,
        productId: String? = nil,
        productVariantId: String? = nil,
        quantity: Int64? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrderLineItem {
        try await self.contract.ecommerce.stores.orders.lines.update(
            storeId: self.storeId,
            orderId: self.orderId,
            lineId: self.lineId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Request.Update(discount: discount, id: id, price: price, productId: productId, productVariantId: productVariantId, quantity: quantity)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.orders.lines.delete(storeId: self.storeId, orderId: self.orderId, lineId: self.lineId) }
}
