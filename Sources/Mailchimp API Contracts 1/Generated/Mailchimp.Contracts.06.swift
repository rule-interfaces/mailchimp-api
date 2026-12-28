public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.Audiences.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var archive: MailchimpContracts1.Audiences.Contacts.Actions.Archive { get }
            var forget: MailchimpContracts1.Audiences.Contacts.Actions.Forget { get }
        }
    }
}

extension MailchimpContracts1.Audiences.Contacts.Actions: HTTP.Interface {}
