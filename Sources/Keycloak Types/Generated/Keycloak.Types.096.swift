public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPAttributeRequired: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        public var scopes: [String]?

        public init(roles: [String]? = nil, scopes: [String]? = nil) {
            self.roles = roles
            self.scopes = scopes
        }
    }
}
