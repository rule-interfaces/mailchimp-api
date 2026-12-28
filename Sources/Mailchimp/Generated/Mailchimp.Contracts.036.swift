public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Order: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let orderId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func order(_ orderId: String) -> Mailchimp.Path.Ecommerce.Store.Order { .init(contract: contract, storeId: storeId, orderId: orderId) }
}

extension Mailchimp.Path.Ecommerce.Store.Order {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder {
        try await self.contract.ecommerce.stores.orders.get(
            storeId: self.storeId,
            orderId: self.orderId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.BillingAddress? = nil,
        campaignId: String? = nil,
        cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.CartId? = nil,
        cancelledAtForeign: String? = nil,
        currencyCode: String? = nil,
        customer: Mailchimp.EcommerceStoresCartsPatch? = nil,
        discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.DiscountTotal? = nil,
        financialStatus: String? = nil,
        fulfillmentStatus: String? = nil,
        id: String? = nil,
        landingSite: String? = nil,
        lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Lines]? = nil,
        orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.OrderTotal? = nil,
        orderUrl: String? = nil,
        outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Outreach? = nil,
        processedAtForeign: String? = nil,
        promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.Promos]? = nil,
        shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingAddress? = nil,
        shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.ShippingTotal? = nil,
        taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update.TaxTotal? = nil,
        trackingCarrier: String? = nil,
        trackingCode: String? = nil,
        trackingNumber: String? = nil,
        trackingUrl: String? = nil,
        updatedAtForeign: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder {
        try await self.contract.ecommerce.stores.orders.update(
            storeId: self.storeId,
            orderId: self.orderId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Request.Update(
                billingAddress: billingAddress,
                campaignId: campaignId,
                cartId: cartId,
                cancelledAtForeign: cancelledAtForeign,
                currencyCode: currencyCode,
                customer: customer,
                discountTotal: discountTotal,
                financialStatus: financialStatus,
                fulfillmentStatus: fulfillmentStatus,
                id: id,
                landingSite: landingSite,
                lines: lines,
                orderTotal: orderTotal,
                orderUrl: orderUrl,
                outreach: outreach,
                processedAtForeign: processedAtForeign,
                promos: promos,
                shippingAddress: shippingAddress,
                shippingTotal: shippingTotal,
                taxTotal: taxTotal,
                trackingCarrier: trackingCarrier,
                trackingCode: trackingCode,
                trackingNumber: trackingNumber,
                trackingUrl: trackingUrl,
                updatedAtForeign: updatedAtForeign
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.orders.delete(storeId: self.storeId, orderId: self.orderId) }
}
