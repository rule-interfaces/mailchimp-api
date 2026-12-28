public import Mailchimp_Publications

extension Mailchimp.Path.CustomerJourneys.Journey {
    public struct Step: Sendable {
        package let contract: MailchimpContracts.API
        package let journeyId: Int64
        package let stepId: Int64
    }
}

extension Mailchimp.Path.CustomerJourneys.Journey {
    public func step(_ stepId: Int64) -> Mailchimp.Path.CustomerJourneys.Journey.Step { .init(contract: contract, journeyId: journeyId, stepId: stepId) }
}
