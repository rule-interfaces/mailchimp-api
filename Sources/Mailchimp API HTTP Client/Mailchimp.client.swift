#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Mailchimp_API

    extension Mailchimp {
        public static func client(key: Mailchimp.Key, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            guard let center = key.dataCenter else {
                throw .invalidFieldValue(value: "", reason: "the API key does not end in a data center, such as -us6")
            }
            let origin: IETF.RFC.`3986`.URI
            do throws(IETF.RFC.`3986`.Error) {
                origin = try IETF.RFC.`3986`.URI(Mailchimp.origin(dc: center))
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try Mailchimp.client(token: key.description, at: origin, over: client)
        }

        public static func client(token: String, at origin: IETF.RFC.`3986`.URI, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            return try client.origin(origin).bearer(token: token)
        }
    }
#endif
