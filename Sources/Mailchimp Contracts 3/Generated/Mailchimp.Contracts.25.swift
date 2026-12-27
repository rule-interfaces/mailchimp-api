public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailchimpContracts3.Lists.Surveys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var createEmail: MailchimpContracts3.Lists.Surveys.Actions.CreateEmail { get }
            var publish: MailchimpContracts3.Lists.Surveys.Actions.Publish { get }
            var unpublish: MailchimpContracts3.Lists.Surveys.Actions.Unpublish { get }
            var replicate: MailchimpContracts3.Lists.Surveys.Actions.Replicate { get }
        }
    }
}

extension MailchimpContracts3.Lists.Surveys.Actions: HTTP.Interface {}
