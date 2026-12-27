#if Mail
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import IETF_RFC_5322
    import IETF_RFC_9110
    import Mail
    import Resend_Sender
    import Synchronization
    import Testing

    @Suite
    struct `Resend.Sender Tests` {
        static func letter() throws -> Email::Email {
            try Email::Email(
                to: [Email::Email.Address("person@example.com")],
                from: Email::Email.Address("sender@example.com"),
                subject: "Code: 1234",
                text: "Hello.",
                date: IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_609_459_200)
            )
        }

        final class Seen: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let requests = Mutex<[IETF.RFC.`9110`.Message.Request<[Byte]>]>([])
        }

        static func replying(_ code: Int, _ json: String, into seen: Seen = Seen()) -> HTTP.Client {
            HTTP.Client { request throws(HTTP.Client.Error) in
                seen.requests.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(code), headers: [], content: Array(json.utf8.map(Byte.init(bitPattern:))))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a text letter is posted as JSON to Resend with the token`() async throws {
            let seen = Seen()
            try await Mail.Sender.resend(token: "secret", client: Self.replying(200, #"{"id":"a"}"#, into: seen)).send(Self.letter())
            let request = try #require(seen.requests.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.headers.contains { $0.name.description.lowercased() == "authorization" && $0.value.description == "Bearer secret" })
            let body = String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(body == #"{"from":"sender@example.com","to":["person@example.com"],"subject":"Code: 1234","text":"Hello."}"#)
        }

        @Test
        func `cc, bcc, reply-to and headers reach the message`() throws {
            let letter = try Email::Email(
                to: [Email::Email.Address("person@example.com")],
                from: Email::Email.Address("sender@example.com"),
                replyTo: Email::Email.Address("help@example.com"),
                cc: [Email::Email.Address("cc@example.com")],
                bcc: [Email::Email.Address("bcc@example.com")],
                date: IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_609_459_200),
                subject: "Code: 1234",
                body: .text("Hello."),
                additionalHeaders: [IETF.RFC.`5322`.Header("X-Topic: login")]
            )
            let message = try Resend.API.Emails.Request.Create(letter)
            #expect(message.cc == .list(["cc@example.com"]))
            #expect(message.bcc == .list(["bcc@example.com"]))
            #expect(message.replyTo == .list(["help@example.com"]))
            #expect(message.headers == ["X-Topic": "login"])
            let request = try Resend.SendEmailRequest(letter)
            #expect(request.cc == .list(["cc@example.com"]))
            #expect(request.bcc == .list(["bcc@example.com"]))
            #expect(request.replyTo == .list(["help@example.com"]))
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refusal keeps Resend's reason without the recipient's address`() async throws {
            let client = Self.replying(403, #"{"statusCode":403,"name":"validation_error","message":"You cannot send to person@example.com yet."}"#)
            await #expect(throws: Mail.Undelivered.refused(reason: "Resend answered 403: You cannot send to yet.")) {
                try await Mail.Sender.resend(token: "secret", client: client).send(Self.letter())
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a rate limit leaves the letter unavailable`() async throws {
            let client = Self.replying(429, #"{"name":"rate_limit_exceeded","message":"Too many requests."}"#)
            await #expect(throws: Mail.Undelivered.unavailable) {
                try await Mail.Sender.resend(token: "secret", client: client).send(Self.letter())
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a token no header can carry leaves every letter unavailable`() async throws {
            let sender = Mail.Sender.resend(token: "two\nlines", client: Self.replying(200, "{}"))
            await #expect(throws: Mail.Undelivered.unavailable) { try await sender.send(Self.letter()) }
            let results = try await sender.send([Self.letter()])
            guard case .failure(.unavailable) = results.first else {
                Issue.record("the batch did not fail as unavailable")
                return
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a batch is one call and answers one result per letter`() async throws {
            let seen = Seen()
            let client = Self.replying(200, #"{"data":[{"id":"a"}]}"#, into: seen)
            let results = try await Mail.Sender.resend(token: "secret", client: client).send([Self.letter(), Self.letter()])
            #expect(seen.requests.withLock { $0.count } == 1)
            #expect(seen.requests.withLock { $0.first.map { String(describing: $0.target).contains("emails/batch") } } == true)
            var succeeded: [Bool] = []
            for result in results {
                switch result {
                case .success: succeeded.append(true)
                case .failure: succeeded.append(false)
                }
            }
            #expect(succeeded == [true, false])
        }
    }
#endif
