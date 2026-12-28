import Mailchimp_Contracts_1
public import Mailchimp_Publications
public import Mailchimp_Types

extension Mailchimp.Path.CustomerJourneys.Journey.Step.Actions {
    public struct Trigger: Sendable {
        package let contract: MailchimpContracts.API
        package let journeyId: Int64
        package let stepId: Int64
    }
}

extension Mailchimp.Path.CustomerJourneys.Journey.Step.Actions {
    public var trigger: Mailchimp.Path.CustomerJourneys.Journey.Step.Actions.Trigger { .init(contract: contract, journeyId: journeyId, stepId: stepId) }
}

extension Mailchimp.Path.CustomerJourneys.Journey.Step.Actions.Trigger {
    public func create(emailAddress: String) async throws(Mailchimp.Failure) {
        try await self.contract.customerJourneys.journeys.steps.actions.trigger.create(
            journeyId: self.journeyId,
            stepId: self.stepId,
            MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Request.Create(emailAddress: emailAddress)
        )
    }
}
