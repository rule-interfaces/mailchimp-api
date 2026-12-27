public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts4.SmsCampaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var cancelSend: MailchimpContracts4.SmsCampaigns.Actions.CancelSend { get }
            var schedule: MailchimpContracts4.SmsCampaigns.Actions.Schedule { get }
            var send: MailchimpContracts4.SmsCampaigns.Actions.Send { get }
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Actions: HTTP.Interface {}
