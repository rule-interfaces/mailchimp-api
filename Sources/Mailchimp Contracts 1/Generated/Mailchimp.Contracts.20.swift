public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.Automations.Emails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var pause: MailchimpContracts1.Automations.Emails.Actions.Pause { get }
            var start: MailchimpContracts1.Automations.Emails.Actions.Start { get }
        }
    }
}

extension MailchimpContracts1.Automations.Emails.Actions: HTTP.Interface {}
