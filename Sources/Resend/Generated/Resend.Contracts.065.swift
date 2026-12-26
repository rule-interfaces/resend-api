public import Resend_Types

extension Resend.Path {
    public struct Oauth: Sendable {
        package let contract: ResendContracts.API
    }
}

extension Resend.Path {
    public var oauth: Resend.Path.Oauth { .init(contract: contract) }
}
