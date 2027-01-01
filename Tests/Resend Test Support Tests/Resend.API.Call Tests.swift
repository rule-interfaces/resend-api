import Interface_Test_Support
import Resend
import Resend_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Resend.API.Call Tests` {
    @Test(.hang)
    func `a call type is named and called through the public import`() async throws {
        let message = Resend.API.Emails.Request.Create(from: "sender@example.com", to: .list(["person@example.com"]), subject: "One", text: "Hello.")
        let call: Resend.API.Call = .emails(.create(.init(), message))
        #expect(call == .emails(.create(.init(), message)))

        let sent = Interface::Interface.Recording<Resend.API.Emails.Request.Create>()
        let resend = Resend.API.holding(sent)
        _ = try await Resend.Path(resend).emails.create(from: "sender@example.com", to: .list(["person@example.com"]), subject: "One", text: "Hello.")
        #expect(sent.calls == [message])
    }
}
