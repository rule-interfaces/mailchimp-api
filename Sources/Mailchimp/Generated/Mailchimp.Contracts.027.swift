public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Carts: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public var carts: Mailchimp.Path.Ecommerce.Store.Carts { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store.Carts {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Carts.Reply.List {
        try await self.contract.ecommerce.stores.carts.list(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        currencyCode: String,
        customer: Mailchimp.EcommerceStoresCartsPost,
        id: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Id,
        lines: [MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.Lines],
        orderTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.OrderTotal,
        campaignId: String? = nil,
        checkoutUrl: String? = nil,
        taxTotal: MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create.TaxTotal? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCart {
        try await self.contract.ecommerce.stores.carts.create(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Carts.Request.Create(
                currencyCode: currencyCode,
                customer: customer,
                id: id,
                lines: lines,
                orderTotal: orderTotal,
                campaignId: campaignId,
                checkoutUrl: checkoutUrl,
                taxTotal: taxTotal
            )
        )
    }
}
