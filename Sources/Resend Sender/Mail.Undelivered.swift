#if Mail
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_9110
    import Resend
    import Resend_HTTP_Client
    import Mail

    extension Mail.Undelivered {
        init(_ failure: Resend.Failure) {
            switch failure {
            case .refused(let status, let reason):
                guard status.isClientError, status.code != 429 else {
                    self = .unavailable
                    return
                }
                let answer = "Resend answered \(status.code)"
                self = .refused(reason: Self.reason(reason).map { "\(answer): \($0)" } ?? answer)

            case .unreachable, .unreadable:
                self = .unavailable
            }
        }
    }
#endif
