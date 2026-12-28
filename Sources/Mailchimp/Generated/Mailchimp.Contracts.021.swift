public import Mailchimp_Publications

extension Mailchimp.Path.CustomerJourneys.Journey.Step {
    public struct Actions: Sendable {
        package let contract: MailchimpContracts.API
        package let journeyId: Int64
        package let stepId: Int64
    }
}

extension Mailchimp.Path.CustomerJourneys.Journey.Step {
    public var actions: Mailchimp.Path.CustomerJourneys.Journey.Step.Actions { .init(contract: contract, journeyId: journeyId, stepId: stepId) }
}
