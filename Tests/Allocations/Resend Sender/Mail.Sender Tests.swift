#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Mail
    import Resend_Sender
    import Testing

    extension Allocations {
        @Test
        func `Sender of the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            // The sender builds the whole client once: every operation of the description is a closure of it.
            Self.record("Mail.Sender.resend(token:client:)", expected: 319) {
                Benchmark.consume(Mail.Sender.resend(token: "secret", client: network))
            }
        }
    }
#endif
