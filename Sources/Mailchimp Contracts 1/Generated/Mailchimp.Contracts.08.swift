public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            var contacts: MailchimpContracts1.Audiences.Contacts { get }
        }
    }
}

extension MailchimpContracts1.Audiences: HTTP.Interface {}
