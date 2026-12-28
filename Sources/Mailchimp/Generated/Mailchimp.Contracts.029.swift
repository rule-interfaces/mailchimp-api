public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Orders: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public var orders: Mailchimp.Path.Ecommerce.Store.Orders { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store.Orders {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        customerId: String? = nil,
        hasOutreach: Bool? = nil,
        campaignId: String? = nil,
        outreachId: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Orders.Reply.List {
        try await self.contract.ecommerce.stores.orders.list(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                customerId: customerId,
                hasOutreach: hasOutreach,
                campaignId: campaignId,
                outreachId: outreachId
            )
        )
    }

    public func create(
        currencyCode: String,
        customer: Mailchimp.EcommerceStoresCartsPost,
        id: String,
        lines: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Lines],
        orderTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.OrderTotal,
        billingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.BillingAddress? = nil,
        campaignId: String? = nil,
        cartId: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.CartId? = nil,
        cancelledAtForeign: String? = nil,
        discountTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.DiscountTotal? = nil,
        financialStatus: String? = nil,
        fulfillmentStatus: String? = nil,
        landingSite: String? = nil,
        orderUrl: String? = nil,
        outreach: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Outreach? = nil,
        processedAtForeign: String? = nil,
        promos: [MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.Promos]? = nil,
        shippingAddress: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingAddress? = nil,
        shippingTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.ShippingTotal? = nil,
        taxTotal: MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create.TaxTotal? = nil,
        trackingCarrier: String? = nil,
        trackingCode: String? = nil,
        trackingNumber: String? = nil,
        trackingUrl: String? = nil,
        updatedAtForeign: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceOrder {
        try await self.contract.ecommerce.stores.orders.create(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Orders.Request.Create(
                currencyCode: currencyCode,
                customer: customer,
                id: id,
                lines: lines,
                orderTotal: orderTotal,
                billingAddress: billingAddress,
                campaignId: campaignId,
                cartId: cartId,
                cancelledAtForeign: cancelledAtForeign,
                discountTotal: discountTotal,
                financialStatus: financialStatus,
                fulfillmentStatus: fulfillmentStatus,
                landingSite: landingSite,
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
}
