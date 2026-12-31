public import Form
public import Mailchimp
public import Mailchimp_API_Contracts_2
public import Mailchimp_API_Types

extension Mailchimp.Path.Ecommerce.Store.Product {
    public struct Images: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let productId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store.Product {
    public var images: Mailchimp.Path.Ecommerce.Store.Product.Images { .init(contract: contract, storeId: storeId, productId: productId) }
}

extension Mailchimp.Path.Ecommerce.Store.Product.Images {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.List {
        try await self.contract.ecommerce.stores.products.images.list(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        id: String,
        url: String,
        variantIds: [MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create.VariantIds]? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Images.Reply.Create {
        try await self.contract.ecommerce.stores.products.images.create(
            storeId: self.storeId,
            productId: self.productId,
            MailchimpContracts2.Ecommerce.Stores.Products.Images.Request.Create(id: id, url: url, variantIds: variantIds)
        )
    }
}
