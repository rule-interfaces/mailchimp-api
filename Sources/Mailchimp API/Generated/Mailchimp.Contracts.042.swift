public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_2
public import Mailchimp_API_Types

extension Mailchimp.Path.Ecommerce.Store.Product {
    public struct Image: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let productId: String
        package let imageId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Product {
    public func image(_ imageId: String) -> Mailchimp.Path.Ecommerce.Store.Product.Image { .init(contract: contract, storeId: storeId, productId: productId, imageId: imageId) }
}

extension Mailchimp.Path.Ecommerce.Store.Product.Image {
    public func get(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Get {
        try await self.contract.ecommerce.stores.products.images.get(
            storeId: self.storeId,
            productId: self.productId,
            imageId: self.imageId,
            MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func update(
        id: String? = nil,
        url: String? = nil,
        variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update.VariantIds]? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Update {
        try await self.contract.ecommerce.stores.products.images.update(
            storeId: self.storeId,
            productId: self.productId,
            imageId: self.imageId,
            MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Update(id: id, url: url, variantIds: variantIds)
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.products.images.delete(storeId: self.storeId, productId: self.productId, imageId: self.imageId) }
}
