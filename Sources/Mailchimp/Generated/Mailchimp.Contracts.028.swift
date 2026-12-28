public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types
public import Mailchimp_Types_1

extension Mailchimp.Path.Ecommerce.Store {
    public struct Customers: Sendable {
        package let contract: MailchimpContracts.API
        package let storeId: String
    }
}

extension Mailchimp.Path.Ecommerce.Store {
    public var customers: Mailchimp.Path.Ecommerce.Store.Customers { .init(contract: contract, storeId: storeId) }
}

extension Mailchimp.Path.Ecommerce.Store.Customers {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        emailAddress: String? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Stores.Customers.Reply.List {
        try await self.contract.ecommerce.stores.customers.list(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Customers.Request.ListQuery(fields: fields, excludeFields: excludeFields, count: count, offset: offset, emailAddress: emailAddress)
        )
    }

    public func create(
        id: String,
        optInStatus: Bool,
        address: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.Address? = nil,
        company: String? = nil,
        emailAddress: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        smsPhoneNumber: String? = nil,
        totalSpent: MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create.TotalSpent? = nil
    ) async throws(Mailchimp.Failure) -> Mailchimp.ECommerceCustomer {
        try await self.contract.ecommerce.stores.customers.create(
            storeId: self.storeId,
            MailchimpContracts2.Ecommerce.Stores.Customers.Request.Create(
                id: id,
                optInStatus: optInStatus,
                address: address,
                company: company,
                emailAddress: emailAddress,
                firstName: firstName,
                lastName: lastName,
                smsPhoneNumber: smsPhoneNumber,
                totalSpent: totalSpent
            )
        )
    }
}
