#if Mail
    public import Email
    public import Mail
    public import Resend

    extension Resend.API.Emails.Request.Create {
        public init(_ letter: Email::Email) throws(Mail.Undelivered) {
            let fields = try Resend.Letter(letter)
            self.init(
                from: fields.from,
                to: .list(fields.to),
                subject: fields.subject,
                bcc: fields.bcc.map { .list($0) },
                cc: fields.cc.map { .list($0) },
                replyTo: fields.replyTo.map { .list($0) },
                html: fields.html,
                text: fields.text,
                headers: fields.headers
            )
        }
    }
#endif
