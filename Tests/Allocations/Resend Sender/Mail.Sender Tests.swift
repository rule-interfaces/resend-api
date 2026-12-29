#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Mail
    import Resend_Sender
    import Testing

    extension Allocations {
        // CEILING: The sender builds the API over the HTTP client, which holds closures. Each concrete interface
        // of the API keeps its operations in a box, so a client of many operations fits a worker thread's stack.
        @Test
        func `Sender of the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            Self.record("Mail.Sender.resend(token:client:)", expected: 373) {
                Benchmark.consume(Mail.Sender.resend(token: "secret", client: network))
            }
        }
    }
#endif
