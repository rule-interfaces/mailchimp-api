public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce {
    public struct Stores: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.Ecommerce {
    public var stores: Mailchimp.Path.Ecommerce.Stores { .init(contract: contract) }
}

extension Mailchimp.Path.Ecommerce.Stores {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Reply.List {
        try await self.contract.ecommerce.stores.list(MailchimpContracts2.Ecommerce.Stores.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset))
    }

    public func create(
        currencyCode: String,
        id: String,
        listId: String,
        name: String,
        address: MailchimpContracts2.Ecommerce.Stores.Request.Create.Address? = nil,
        domain: String? = nil,
        emailAddress: String? = nil,
        isSyncing: Bool? = nil,
        moneyFormat: String? = nil,
        phone: String? = nil,
        platform: String? = nil,
        primaryLocale: String? = nil,
        timezone: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore {
        try await self.contract.ecommerce.stores.create(
            MailchimpContracts2.Ecommerce.Stores.Request.Create(
                currencyCode: currencyCode,
                id: id,
                listId: listId,
                name: name,
                address: address,
                domain: domain,
                emailAddress: emailAddress,
                isSyncing: isSyncing,
                moneyFormat: moneyFormat,
                phone: phone,
                platform: platform,
                primaryLocale: primaryLocale,
                timezone: timezone
            )
        )
    }
}
