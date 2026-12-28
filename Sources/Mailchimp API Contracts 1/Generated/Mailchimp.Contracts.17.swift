public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var archive: MailchimpContracts1.Automations.Actions.Archive { get }
            var pauseAllEmails: MailchimpContracts1.Automations.Actions.PauseAllEmails { get }
            var startAllEmails: MailchimpContracts1.Automations.Actions.StartAllEmails { get }
        }
    }
}

extension MailchimpContracts1.Automations.Actions: HTTP.Interface {}
