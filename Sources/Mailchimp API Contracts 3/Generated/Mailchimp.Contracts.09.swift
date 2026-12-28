public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts3.Lists.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var deletePermanent: MailchimpContracts3.Lists.Members.Actions.DeletePermanent { get }
        }
    }
}

extension MailchimpContracts3.Lists.Members.Actions: HTTP.Interface {}
