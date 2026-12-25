#if Mail
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_9110
    public import Mail
    public import Resend
    import Resend_HTTP_Client

    extension Mail.Sender {
        public static func resend(_ api: Resend.API) -> Mail.Sender {
            Mail.Sender(
                sendLetter: { input throws(Mail.Undelivered) in
                    let request = try Resend.API.Emails.Request.Create(input.letter)
                    do throws(Resend.Failure) {
                        _ = try await api.emails.create(.init(), request)
                    } catch {
                        throw Mail.Undelivered(error)
                    }
                },
                sendLetters: { input in
                    await Resend.deliver(input.letters, over: api)
                }
            )
        }

        public static func resend(token: String, client: HTTP.Client) -> Mail.Sender {
            do throws(IETF.RFC.`9110`.Field.Error) {
                return resend(Resend.API(over: try Resend.client(token: Resend.Token(token), over: client)))
            } catch {
                return Mail.Sender(
                    sendLetter: { _ throws(Mail.Undelivered) in throw .unavailable },
                    sendLetters: { input in input.letters.map { _ in .failure(.unavailable) } }
                )
            }
        }
    }
#endif
