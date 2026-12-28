public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPAttributeSelector: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?

        public init(scopes: [String]? = nil) {
            self.scopes = scopes
        }
    }
}
