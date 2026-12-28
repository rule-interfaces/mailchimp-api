public import Mailchimp_Publications

extension Mailchimp.Path.CustomerJourneys {
    public struct Journey: Sendable {
        package let contract: MailchimpContracts.API
        package let journeyId: Int64
    }
}

extension Mailchimp.Path.CustomerJourneys {
    public func journey(_ journeyId: Int64) -> Mailchimp.Path.CustomerJourneys.Journey { .init(contract: contract, journeyId: journeyId) }
}
