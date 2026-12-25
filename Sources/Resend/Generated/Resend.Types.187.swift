public import JSON
public import JSON_Macros

extension Resend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableRef: Hashable, Sendable, JSON.Coded {
        public var `var`: String

        public init(`var`: String) {
            self.`var` = `var`
        }
    }
}
