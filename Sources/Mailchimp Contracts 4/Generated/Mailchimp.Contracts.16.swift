public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts4.SmsCampaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CancelSend: CancelSend.Interface, Sendable {
        public protocol Interface {
            func create(smsCampaignId: String) async throws(Mailchimp.Failure)
        }
    }
}

extension MailchimpContracts4.SmsCampaigns.Actions.CancelSend: HTTP.Interface {}

extension MailchimpContracts4.SmsCampaigns.Actions.CancelSend.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/sms-campaigns"
        \.smsCampaignId
        "actions/cancel-send"
    }
}
