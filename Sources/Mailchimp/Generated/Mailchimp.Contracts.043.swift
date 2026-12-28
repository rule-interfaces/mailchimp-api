public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store.Product {
    public struct Variant: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let productId: String
        package let variantId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Product {
    public func variant(_ variantId: String) -> Mailchimp.Path.Ecommerce.Store.Product.Variant { .init(contract: contract, storeId: storeId, productId: productId, variantId: variantId) }
}

extension Mailchimp.Path.Ecommerce.Store.Product.Variant {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant {
        try await self.contract.ecommerce.stores.products.variants.get(
            storeId: self.storeId,
            productId: self.productId,
            variantId: self.variantId,
            MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func upsert(
        backorders: String? = nil,
        id: String? = nil,
        imageUrl: String? = nil,
        inventoryQuantity: Int64? = nil,
        price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert.Price? = nil,
        sku: String? = nil,
        title: String? = nil,
        url: String? = nil,
        visibility: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant {
        try await self.contract.ecommerce.stores.products.variants.upsert(
            storeId: self.storeId,
            productId: self.productId,
            variantId: self.variantId,
            MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Upsert(
                backorders: backorders,
                id: id,
                imageUrl: imageUrl,
                inventoryQuantity: inventoryQuantity,
                price: price,
                sku: sku,
                title: title,
                url: url,
                visibility: visibility
            )
        )
    }

    public func update(
        backorders: String? = nil,
        imageUrl: String? = nil,
        inventoryQuantity: Int64? = nil,
        price: MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update.Price? = nil,
        sku: String? = nil,
        title: String? = nil,
        url: String? = nil,
        visibility: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProductVariant {
        try await self.contract.ecommerce.stores.products.variants.update(
            storeId: self.storeId,
            productId: self.productId,
            variantId: self.variantId,
            MailchimpContracts2.Ecommerce.Stores.Products.Variants.Request.Update(
                backorders: backorders,
                imageUrl: imageUrl,
                inventoryQuantity: inventoryQuantity,
                price: price,
                sku: sku,
                title: title,
                url: url,
                visibility: visibility
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) {
        try await self.contract.ecommerce.stores.products.variants.delete(storeId: self.storeId, productId: self.productId, variantId: self.variantId)
    }
}
