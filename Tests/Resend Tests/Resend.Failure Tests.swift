import Byte
import HTTP
import HTTP_Router
import Resend
import Testing

@Suite struct `Resend.Failure Tests` {}

extension `Resend.Failure Tests` {
    struct Offline: Swift.Error {}

    @Test
    func `a call that gets no answer is unreachable`() async {
        let resend = Resend.Path(Resend.API(sending: { _ in throw Offline() }))

        await #expect(throws: Resend.Failure.unreachable) {
            _ = try await resend.contacts.get()
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        let resend = Resend.Path(
            Resend.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: "not JSON".utf8.map(Byte.init(bitPattern:)))
            })
        )

        await #expect(throws: Resend.Failure.unreadable) {
            _ = try await resend.contacts.get()
        }
    }

    @Test(arguments: ["Not found", nil] as [Swift.String?])
    func `a refusal is written as it is read`(reason: Swift.String?) throws {
        let failure = Resend.Failure.refused(.notFound, reason: reason)
        var response = HTTP.Router.Response(status: .ok)
        try Resend.Failure.refusal.serialize(failure, into: &response)

        #expect(try Resend.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a failure without a refusal is not written`() {
        var response = HTTP.Router.Response(status: .ok)

        #expect(throws: HTTP.Router.Error.unprintable) {
            try Resend.Failure.refusal.serialize(.unreachable, into: &response)
        }
    }
}
