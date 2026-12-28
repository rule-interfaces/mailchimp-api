public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Ecommerce.Store {
    public struct Product: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let productId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func product(_ productId: String) -> Mailchimp.Path.Ecommerce.Store.Product { .init(contract: contract, storeId: storeId, productId: productId) }
}

extension Mailchimp.Path.Ecommerce.Store.Product {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct {
        try await self.contract.ecommerce.stores.products.get(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func upsert(
        id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Id,
        description: String? = nil,
        handle: String? = nil,
        imageUrl: String? = nil,
        images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Images]? = nil,
        publishedAtForeign: String? = nil,
        title: String? = nil,
        type: String? = nil,
        url: String? = nil,
        variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert.Variants]? = nil,
        vendor: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct {
        try await self.contract.ecommerce.stores.products.upsert(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Request.Upsert(
                id: id,
                description: description,
                handle: handle,
                imageUrl: imageUrl,
                images: images,
                publishedAtForeign: publishedAtForeign,
                title: title,
                type: type,
                url: url,
                variants: variants,
                vendor: vendor
            )
        )
    }

    public func update(
        description: String? = nil,
        handle: String? = nil,
        id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Id? = nil,
        imageUrl: String? = nil,
        images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Images]? = nil,
        publishedAtForeign: String? = nil,
        title: String? = nil,
        type: String? = nil,
        url: String? = nil,
        variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Update.Variants]? = nil,
        vendor: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct {
        try await self.contract.ecommerce.stores.products.update(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Request.Update(
                description: description,
                handle: handle,
                id: id,
                imageUrl: imageUrl,
                images: images,
                publishedAtForeign: publishedAtForeign,
                title: title,
                type: type,
                url: url,
                variants: variants,
                vendor: vendor
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.products.delete(storeId: self.storeId, productId: self.productId) }
}
