public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ResendContracts.API.Suppressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var add: ResendContracts.API.Suppressions.Batch.Add { get }
            var remove: ResendContracts.API.Suppressions.Batch.Remove { get }
        }
    }
}

extension ResendContracts.API.Suppressions.Batch: HTTP.Interface {}
