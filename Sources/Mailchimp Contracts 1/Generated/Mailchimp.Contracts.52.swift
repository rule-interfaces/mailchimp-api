public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.CustomerJourneys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journeys: Journeys.Interface, Sendable {
        public protocol Interface {
            var steps: MailchimpContracts1.CustomerJourneys.Journeys.Steps { get }
        }
    }
}

extension MailchimpContracts1.CustomerJourneys.Journeys: HTTP.Interface {}
