public import Coder
public import IETF_RFC_9562
public import Resend_Types

extension Resend.Path {
    public struct Log: Sendable {
        package let contract: ResendContracts.API
        package let logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Resend.Path {
    public func log(_ logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Resend.Path.Log { .init(contract: contract, logId: logId) }
}

extension Resend.Path.Log {
    public func get() async throws(Resend.Failure) -> Resend.Log { try await self.contract.logs.get(logId: self.logId) }
}
