#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Resend

    extension Resend {
        public static func client(token: Resend.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.resend.com"))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Authorization"), value: try .init("Bearer \(token.description)")))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "User-Agent"), value: .init(unchecked: "resend-api")))
        }
    }
#endif
