public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Ecommerce.Store {
    public struct Products: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public var products: Mailchimp.Path.Ecommerce.Store.Products { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store.Products {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Products.Reply.List {
        try await self.contract.ecommerce.stores.products.list(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Products.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset)
        )
    }

    public func create(
        id: MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Id,
        title: String,
        variants: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Variants],
        description: String? = nil,
        handle: String? = nil,
        imageUrl: String? = nil,
        images: [MailchimpContracts2.Ecommerce.Stores.Products.Request.Create.Images]? = nil,
        publishedAtForeign: String? = nil,
        type: String? = nil,
        url: String? = nil,
        vendor: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceProduct {
        try await self.contract.ecommerce.stores.products.create(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Products.Request.Create(
                id: id,
                title: title,
                variants: variants,
                description: description,
                handle: handle,
                imageUrl: imageUrl,
                images: images,
                publishedAtForeign: publishedAtForeign,
                type: type,
                url: url,
                vendor: vendor
            )
        )
    }
}
