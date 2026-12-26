#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Resend
    import Resend_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let token: Resend.Token = "secret"
            // The client is a value of closures and texts: the origin and each header build theirs once.
            Self.record("Resend.client(token:over:)", expected: 17) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Resend.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
