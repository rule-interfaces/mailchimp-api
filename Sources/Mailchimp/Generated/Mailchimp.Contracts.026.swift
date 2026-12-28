public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce {
    public struct Store: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce {
    public func store(_ storeId: String) -> Mailchimp.Path.Ecommerce.Store { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore {
        try await self.contract.ecommerce.stores.get(storeId: self.storeId, MailchimpContracts2.Ecommerce.Stores.Request.GetQuery(fields: fields, excludeFields: excludeFields))
    }

    public func update(
        address: MailchimpContracts2.Ecommerce.Stores.Request.Update.Address? = nil,
        currencyCode: String? = nil,
        domain: String? = nil,
        emailAddress: String? = nil,
        isSyncing: Bool? = nil,
        moneyFormat: String? = nil,
        name: String? = nil,
        phone: String? = nil,
        platform: String? = nil,
        primaryLocale: String? = nil,
        timezone: String? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceStore {
        try await self.contract.ecommerce.stores.update(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Request.Update(
                address: address,
                currencyCode: currencyCode,
                domain: domain,
                emailAddress: emailAddress,
                isSyncing: isSyncing,
                moneyFormat: moneyFormat,
                name: name,
                phone: phone,
                platform: platform,
                primaryLocale: primaryLocale,
                timezone: timezone
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.delete(storeId: self.storeId) }
}
