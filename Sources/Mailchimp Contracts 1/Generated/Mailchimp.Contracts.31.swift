public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailchimp_Publications
public import Mailchimp_Types

extension MailchimpContracts1.Campaigns.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replicate: Replicate.Interface, Sendable {
        public protocol Interface {
            func create(campaignId: String) async throws(Mailchimp.Failure) -> Mailchimp.Campaign
        }
    }
}

extension MailchimpContracts1.Campaigns.Actions.Replicate: HTTP.Interface {}

extension MailchimpContracts1.Campaigns.Actions.Replicate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3.0/campaigns"
        \.campaignId
        "actions/replicate"
    }
}
