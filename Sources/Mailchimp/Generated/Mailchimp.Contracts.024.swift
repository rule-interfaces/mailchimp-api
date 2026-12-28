public import Form
public import Mailchimp_Contracts_2
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.Ecommerce {
    public struct Orders: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.Ecommerce {
    public var orders: Mailchimp.Path.Ecommerce.Orders { .init(contract: contract) }
}

extension Mailchimp.Path.Ecommerce.Orders {
    public func list(
        fields: Mailchimp.Joined<String>? = nil,
        excludeFields: Mailchimp.Joined<String>? = nil,
        count: Int64? = nil,
        offset: Int64? = nil,
        campaignId: String? = nil,
        outreachId: String? = nil,
        customerId: String? = nil,
        hasOutreach: Bool? = nil
    ) async throws(Mailchimp.Failure) -> MailchimpContracts2.Ecommerce.Orders.Reply.List {
        try await self.contract.ecommerce.orders.list(
            MailchimpContracts2.Ecommerce.Orders.Request.ListQuery(
                fields: fields,
                excludeFields: excludeFields,
                count: count,
                offset: offset,
                campaignId: campaignId,
                outreachId: outreachId,
                customerId: customerId,
                hasOutreach: hasOutreach
            )
        )
    }
}
