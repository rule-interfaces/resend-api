public import Resend_Types

extension Resend {
    public struct Path: Sendable {
        package let contract: ResendContracts.API

        public init(_ api: ResendContracts.API) { contract = api }
    }
}
