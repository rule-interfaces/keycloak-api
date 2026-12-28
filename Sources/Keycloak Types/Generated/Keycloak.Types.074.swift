public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RolesRepresentation: Hashable, Sendable, JSON.Coded {
        public var realm: [Keycloak.RoleRepresentation]?
        public var client: [String: [Keycloak.RoleRepresentation]]?
        public var application: [String: [Keycloak.RoleRepresentation]]?

        public init(realm: [Keycloak.RoleRepresentation]? = nil, client: [String: [Keycloak.RoleRepresentation]]? = nil, application: [String: [Keycloak.RoleRepresentation]]? = nil) {
            self.realm = realm
            self.client = client
            self.application = application
        }
    }
}
