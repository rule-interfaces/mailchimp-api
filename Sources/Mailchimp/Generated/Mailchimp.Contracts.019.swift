public import Mailchimp_Publications

extension Mailchimp.Path.CustomerJourneys.Journey {
    public struct Steps: Sendable {
        package let contract: MailchimpContracts.API
        package let journeyId: Int64
    }
}

extension Mailchimp.Path.CustomerJourneys.Journey {
    public var steps: Mailchimp.Path.CustomerJourneys.Journey.Steps { .init(contract: contract, journeyId: journeyId) }
}
