public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var cancelSend: MailchimpContracts1.Campaigns.Actions.CancelSend { get }
            var createResend: MailchimpContracts1.Campaigns.Actions.CreateResend { get }
            var pause: MailchimpContracts1.Campaigns.Actions.Pause { get }
            var replicate: MailchimpContracts1.Campaigns.Actions.Replicate { get }
            var resume: MailchimpContracts1.Campaigns.Actions.Resume { get }
            var schedule: MailchimpContracts1.Campaigns.Actions.Schedule { get }
            var send: MailchimpContracts1.Campaigns.Actions.Send { get }
            var test: MailchimpContracts1.Campaigns.Actions.Test { get }
            var unschedule: MailchimpContracts1.Campaigns.Actions.Unschedule { get }
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions: HTTP.Interface {}
