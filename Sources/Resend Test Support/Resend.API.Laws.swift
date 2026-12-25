public import HTTP
public import HTTP_Router
public import Resend

extension Resend.API {
    @frozen
    public enum Laws {}
}

extension Resend.API.Laws {
    public static func reads(_ call: Resend.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Resend.API.router)
    }

    public static func answers(_ message: Resend.API.Emails.Request.Create, as implementation: Resend.API) async -> Bool {
        let client = Resend.API(sending: Resend.API.served(implementation))
        return await refusal(of: message, by: implementation) == refusal(of: message, by: client)
    }

    private static func refusal(of message: Resend.API.Emails.Request.Create, by resend: Resend.API) async -> Resend.Failure? {
        do throws(Resend.Failure) {
            _ = try await resend.emails.create(.init(), message)
            return nil
        } catch {
            return error
        }
    }
}
