public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.CustomerJourneys.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            var actions: MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions { get }
        }
    }
}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps: HTTP.Interface {}
