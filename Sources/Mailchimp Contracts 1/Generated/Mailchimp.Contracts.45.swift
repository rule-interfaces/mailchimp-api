public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts1.ConnectedSites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var verifyScriptInstallation: MailchimpContracts1.ConnectedSites.Actions.VerifyScriptInstallation { get }
            var enablePixel: MailchimpContracts1.ConnectedSites.Actions.EnablePixel { get }
            var disablePixel: MailchimpContracts1.ConnectedSites.Actions.DisablePixel { get }
        }
    }
}

extension MailchimpContracts1.ConnectedSites.Actions: HTTP.Interface {}
