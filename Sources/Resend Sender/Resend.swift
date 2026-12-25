#if Mail
    import Email
    import HTTP
    import IETF_RFC_9110
    import Mail
    import Resend

    extension Resend {
        static let batchLimit = 100

        static func deliver(_ letters: [Email::Email], over api: Resend.API) async -> [Result<Void, Mail.Undelivered>] {
            var results = [Result<Void, Mail.Undelivered>?](repeating: nil, count: letters.count)
            var batch: [(index: Int, message: Resend.SendEmailRequest)] = []
            for (index, letter) in letters.enumerated() {
                do throws(Mail.Undelivered) {
                    batch.append((index, try Resend.SendEmailRequest(letter)))
                } catch {
                    results[index] = .failure(error)
                }
            }
            var start = 0
            while start < batch.count {
                let chunk = Array(batch[start..<min(start + batchLimit, batch.count)])
                start += batchLimit
                do throws(Resend.Failure) {
                    let reply = try await api.emails.batch.create(.init(), chunk.map(\.message))
                    let accepted = reply.data?.count ?? 0
                    for (offset, entry) in chunk.enumerated() {
                        results[entry.index] = offset < accepted ? .success(()) : .failure(.refused(reason: nil))
                    }
                } catch {
                    for entry in chunk { results[entry.index] = .failure(Mail.Undelivered(error)) }
                }
            }
            return results.map { result in
                if let result { result } else { .failure(.unavailable) }
            }
        }
    }
#endif
