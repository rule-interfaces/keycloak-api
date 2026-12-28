public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        public var permissions: [Keycloak.Permission]?

        public init(permissions: [Keycloak.Permission]? = nil) {
            self.permissions = permissions
        }
    }
}
