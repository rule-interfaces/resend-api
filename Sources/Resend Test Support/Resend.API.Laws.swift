public import HTTP
public import HTTP_Router
import Interface_Test_Support
public import Resend

extension Resend.API {
    public enum Laws {}
}

extension Resend.API.Laws {
    public static func reads(_ call: Resend.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Resend.API.router)
    }

    public static func answers(_ message: Resend.API.Emails.Request.Create, as implementation: Resend.API) async -> Bool {
        let client = Resend.API(sending: Resend.API.served(implementation))
        return await Interface::Interface.Laws.alike(implementation, client) { resend throws(Resend.Failure) in
            _ = try await resend.emails.create(.init(), message)
        }
    }
}
