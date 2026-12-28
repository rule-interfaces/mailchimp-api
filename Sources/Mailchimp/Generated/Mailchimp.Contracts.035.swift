public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Customer: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
        package let customerId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public func customer(_ customerId: String) -> Mailchimp.Path.Ecommerce.Store.Customer { .init(contract: contract, storeId: storeId, customerId: customerId) }
}

extension Mailchimp.Path.Ecommerce.Store.Customer {
    public func get(fields: Mailchimp.Joined<String>? = nil, excludeFields: Mailchimp.Joined<String>? = nil) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer {
        try await self.contract.ecommerce.stores.customers.get(
            storeId: self.storeId,
            customerId: self.customerId,
            MailchimpContracts2.Ecommerce.Stores.Customers.Request.GetQuery(fields: fields, excludeFields: excludeFields)
        )
    }

    public func upsert(
        address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.Address? = nil,
        company: String? = nil,
        emailAddress: String? = nil,
        firstName: String? = nil,
        id: String? = nil,
        lastName: String? = nil,
        optInStatus: Bool? = nil,
        smsPhoneNumber: String? = nil,
        totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert.TotalSpent? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer {
        try await self.contract.ecommerce.stores.customers.upsert(
            storeId: self.storeId,
            customerId: self.customerId,
            MailchimpContracts2.Ecommerce.Stores.Customers.Request.Upsert(
                address: address,
                company: company,
                emailAddress: emailAddress,
                firstName: firstName,
                id: id,
                lastName: lastName,
                optInStatus: optInStatus,
                smsPhoneNumber: smsPhoneNumber,
                totalSpent: totalSpent
            )
        )
    }

    public func update(
        id: String? = nil,
        address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.Address? = nil,
        company: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        optInStatus: Bool? = nil,
        totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update.TotalSpent? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer {
        try await self.contract.ecommerce.stores.customers.update(
            storeId: self.storeId,
            customerId: self.customerId,
            MailchimpContracts2.Ecommerce.Stores.Customers.Request.Update(
                id: id,
                address: address,
                company: company,
                firstName: firstName,
                lastName: lastName,
                optInStatus: optInStatus,
                totalSpent: totalSpent
            )
        )
    }

    public func delete() async throws(Mailchimp.Failure) { try await self.contract.ecommerce.stores.customers.delete(storeId: self.storeId, customerId: self.customerId) }
}
