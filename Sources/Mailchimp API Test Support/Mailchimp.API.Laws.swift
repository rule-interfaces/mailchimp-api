public import Mailchimp_API

extension Mailchimp.API {
    public enum Laws {}
}

extension Mailchimp.API.Laws {
    public static func reads(_ call: Mailchimp.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mailchimp.API.router)
    }
}
