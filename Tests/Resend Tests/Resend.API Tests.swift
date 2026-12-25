import Byte
import HTTP
import HTTP_Router
import IETF_RFC_4648
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Resend
import Resend_Test_Support
import Testing

extension Resend.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Resend.API.Test.Unit {
    static let message = Resend.API.Emails.Request.Create(from: "sender@example.com", to: .list(["person@example.com"]), subject: "Code: 1234", text: "Hello.")

    // TRACKING: rule-codes/toolchain-issues#138, a temporary's borrowed span stops the 6.4.4 compiler.
    static func read<Value: JSON.Coded>(_ type: Value.Type, _ text: String) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func written<Value: JSON.Coded>(_ value: Value) throws -> String {
        var bytes: [UInt8] = []
        try Value.coder.serialize(value, into: &bytes)
        return String(decoding: bytes, as: UTF8.self)
    }

    @Test
    func `a send is printed as a POST of the message as JSON and read back`() throws {
        let request = try Resend.API.router.request(for: .emails(.create(.init(), Self.message)))

        #expect(request.method == .post)
        #expect(request.target.reference == "/emails")
        #expect(try Resend.API.Laws.reads(.emails(.create(.init(idempotencyKey: "key-1"), Self.message))))
        #expect(
            Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                == #"{"from":"sender@example.com","to":["person@example.com"],"subject":"Code: 1234","text":"Hello."}"#
        )
    }

    @Test
    func `an attachment's content is written as Base64 text`() throws {
        let attachment = Resend.Attachment(content: .init(bytes: "fo".utf8.map(Byte.init(bitPattern:))), filename: "note.txt")

        #expect(try Self.written(attachment) == #"{"content":"Zm8=","filename":"note.txt"}"#)
        #expect(try Self.read(Resend.Attachment.self, #"{"content":"Zm8=","filename":"note.txt"}"#) == attachment)
    }

    @Test
    func `the description's example email reads and writes back`() throws {
        let email = try Self.read(
            Resend.Email.self,
            #"{"object":"email","id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c","message_id":"<202301010000.4ef9a417@email.example.com>","to":["delivered@resend.dev"],"from":"Acme <onboarding@resend.dev>","created_at":"2023-04-03 22:13:42.674981+00","subject":"Hello World","html":"Congrats on sending your <strong>first email</strong>!","last_event":"delivered","scheduled_at":"2023-04-03 22:13:42.674981+00"}"#
        )

        #expect(email.id == "4ef9a417-02e9-4d39-ad75-9611e0fcc33c")
        #expect(email.to == ["delivered@resend.dev"])
        #expect(email.from == "Acme <onboarding@resend.dev>")
        #expect(try Self.read(Resend.Email.self, Self.written(email)) == email)
    }

    @Test
    func `the description's example domain reads and writes back`() throws {
        let domain = try Self.read(
            Resend.Domain.self,
            #"{"object":"domain","id":"d91cd9bd-1176-453e-8fc1-35364d380206","name":"example.com","status":"not_started","created_at":"2023-04-26 20:21:26.347412+00","region":"us-east-1"}"#
        )

        #expect(domain.name == "example.com")
        #expect(domain.region == "us-east-1")
        #expect(try Self.read(Resend.Domain.self, Self.written(domain)) == domain)
    }

    @Test
    func `the description's example variable reference reads and writes back`() throws {
        let value = try Self.read(Resend.TemplateVariableValue.self, #"{"var":"event.firstName"}"#)

        #expect(value == .variableRef(Resend.VariableRef(var: "event.firstName")))
        #expect(try Self.written(value) == #"{"var":"event.firstName"}"#)
    }

    @Test(
        .timeLimit(.minutes(1)),
        arguments: [
            (
                429, #"{"name":"rate_limit_exceeded","statusCode":429,"message":"Too many rechecks. You can recheck 10 times an hour and 50 times a day."}"#,
                "Too many rechecks. You can recheck 10 times an hour and 50 times a day."
            ),
            (
                422, #"{"name":"validation_error","statusCode":422,"message":"Step \"send_welcome\": The template variable \"MANAGE_EMAIL_URL\" has no fallback value and is not set in the step."}"#,
                #"Step "send_welcome": The template variable "MANAGE_EMAIL_URL" has no fallback value and is not set in the step."#
            ),
            (
                409, #"{"name":"resource_locked","statusCode":409,"message":"The automation changed while it was being enabled. Try again."}"#,
                "The automation changed while it was being enabled. Try again."
            ),
            (422, #"{"name":"validation_error","statusCode":422,"message":"The `drain` field must be a `boolean`."}"#, "The `drain` field must be a `boolean`."),
            (422, #"{"name":"validation_error","statusCode":422,"message":"This run was already retried."}"#, "This run was already retried."),
            (429, #"{"name":"run_quota_exceeded","statusCode":429,"message":"You have reached your plan's automation run limit."}"#, "You have reached your plan's automation run limit."),
        ]
    )
    func `each of the description's example errors gives its message as the reason`(status: Int, body: String, reason: String) async {
        let resend = Resend.API(sending: { _ in
            HTTP.Router.Response(status: .init(status), headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Resend.Failure.refused(.init(status), reason: reason)) {
            try await resend.emails.create(.init(), Self.message)
        }
    }
}

extension Resend.API.Test.Integration {
    static let message = Resend.API.Test.Unit.message

    @Test(.timeLimit(.minutes(1)))
    func `the root built over the served fake keeps each message it was sent`() async throws {
        let sent = Interface::Interface.Recording<Resend.API.Emails.Request.Create>()
        let resend = Resend.API(sending: Resend.API.served(.holding(sent)))

        _ = try await resend.emails.create(.init(), Self.message)

        #expect(sent.calls == [Self.message])
    }

    @Test(.timeLimit(.minutes(1)))
    func `a message sent through the answer ends as the implementation called directly`() async {
        let resend = Resend.API.holding(Interface::Interface.Recording())

        #expect(await Resend.API.Laws.answers(Self.message, as: resend))
        #expect(await Resend.API.Laws.answers(.init(from: "sender@example.com", to: .list(["person@example.com"]), subject: "Empty"), as: resend))
    }
}

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
    import Resend_HTTP_Client
    import Synchronization

    extension Resend.Token {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Resend.Token.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `a send goes to Resend with its method, path, headers and body`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let sent = Interface::Interface.Recording<Resend.API.Emails.Request.Create>()
            let fake = Resend.API.holding(sent)
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await HTTP.answer(request, with: fake)
            }
            let resend = Resend.API(over: try Resend.client(token: "secret", over: network))

            _ = try await resend.emails.create(.init(idempotencyKey: "key-1"), Resend.API.Test.Unit.message)

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.resend.com/emails")
            #expect(request.headers[.authorization].first?.text == "Bearer secret")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "idempotency-key")].first?.text == "key-1")
            #expect(request.headers[.init(unchecked: "user-agent")].first?.text == "resend-api")
            #expect(request.headers[.init(unchecked: "accept")].first?.text == "application/json")
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"from":"sender@example.com","to":["person@example.com"],"subject":"Code: 1234","text":"Hello."}"#
            )
            #expect(sent.calls == [Resend.API.Test.Unit.message])
        }
    }
#endif
