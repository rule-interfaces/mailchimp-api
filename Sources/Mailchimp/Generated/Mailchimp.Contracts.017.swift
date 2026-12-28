public import Mailchimp_Publications

extension Mailchimp.Path.CustomerJourneys {
    public struct Journeys: Sendable {
        package let contract: MailchimpContracts.API
    }
}

extension Mailchimp.Path.CustomerJourneys {
    public var journeys: Mailchimp.Path.CustomerJourneys.Journeys { .init(contract: contract) }
}
