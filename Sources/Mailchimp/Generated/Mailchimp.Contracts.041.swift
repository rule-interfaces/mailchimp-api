public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Product {
    public struct Variants: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let productId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Product {
    public var variants: Mailchimp.Path.Ecommerce.Store.Product.Variants { .init(contract: contract, storeId: storeId, productId: productId) }
}

extension Mailchimp.Path.Ecommerce.Store.Product.Variants {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Variants.Reply.List {
        try await self.contract.ecommerce.stores.products.variants.list(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        id: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Id,
        title: String,
        backorders: String? = nil,
        imageUrl: String? = nil,
        inventoryQuantity: Int64? = nil,
        price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create.Price? = nil,
        sku: String? = nil,
        url: String? = nil,
        visibility: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant {
        try await self.contract.ecommerce.stores.products.variants.create(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Create(
                id: id,
                title: title,
                backorders: backorders,
                imageUrl: imageUrl,
                inventoryQuantity: inventoryQuantity,
                price: price,
                sku: sku,
                url: url,
                visibility: visibility
            )
        )
    }
}
