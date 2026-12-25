import Byte_Test_Support
public import HTTP_Router
import HTTP_Router_Interface
public import Interface_Test_Support
import JSON
public import Resend

extension Resend.API {
    public static func holding(
        _ sent: Interface::Interface.Recording<Resend.API.Emails.Request.Create>,
        batched: Interface::Interface.Recording<Resend.SendEmailRequest> = .init()
    ) -> Self {
        Resend.API(sending: { request in
            do {
                switch try Resend.API.router.call(for: request) {
                case .emails(.create(let input)):
                    guard input.request.text != nil || input.request.html != nil else {
                        return HTTP.Router.Response(status: .unprocessableContent)
                    }
                    sent.record(input.request)
                    return try accepted(Resend.SendEmailResponse(id: "held"))

                case .emails(.batch(.create(let input))):
                    guard input.request.count <= 100 else { return HTTP.Router.Response(status: .unprocessableContent) }
                    for message in input.request { batched.record(message) }
                    let reply = Resend.CreateBatchEmailsResponse(data: input.request.map { _ in .init(id: "held") })
                    return try accepted(reply)

                default:
                    return HTTP.Router.Response(status: .notFound)
                }
            } catch {
                return HTTP.Router.Response(status: .badRequest)
            }
        })
    }

    public static func served(_ api: Resend.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }

    private static func accepted<Value: JSON.Coded>(_ value: Value) throws(JSON.Error) -> HTTP.Router.Response {
        var text: [UInt8] = []
        try Value.coder.serialize(value, into: &text)
        return HTTP.Router.Response(status: .ok, headers: [], content: text.map(Byte.init(bitPattern:)))
    }
}
