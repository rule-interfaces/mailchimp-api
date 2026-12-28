public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts2.LandingPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var publish: MailchimpContracts2.LandingPages.Actions.Publish { get }
            var unpublish: MailchimpContracts2.LandingPages.Actions.Unpublish { get }
        }
    }
}

extension MailchimpContracts2.LandingPages.Actions: HTTP.Interface {}
