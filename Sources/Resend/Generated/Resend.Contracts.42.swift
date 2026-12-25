public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Resend.API.Suppressions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var add: Resend.API.Suppressions.Batch.Add { get }
            var remove: Resend.API.Suppressions.Batch.Remove { get }
        }
    }
}

extension Resend.API.Suppressions.Batch: HTTP.Interface {}
