public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var trigger: MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger { get }
        }
    }
}

extension MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions: HTTP.Interface {}
