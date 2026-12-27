public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerJourneys: CustomerJourneys.Interface, Sendable {
        public protocol Interface {
            var journeys: MailchimpContracts1.CustomerJourneys.Journeys { get }
        }
    }
}

extension MailchimpContracts1.CustomerJourneys: HTTP.Interface {}
