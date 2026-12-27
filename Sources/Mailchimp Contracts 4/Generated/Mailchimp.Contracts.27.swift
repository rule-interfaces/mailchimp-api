public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts4.VerifiedDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var verify: MailchimpContracts4.VerifiedDomains.Actions.Verify { get }
        }
    }
}

extension MailchimpContracts4.VerifiedDomains.Actions: HTTP.Interface {}
