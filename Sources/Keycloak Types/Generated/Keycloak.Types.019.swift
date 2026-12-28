import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingsRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("realmMappings")
        public var realmMappings: [Keycloak.RoleRepresentation]?
        @Named("clientMappings")
        public var clientMappings: [String: Keycloak.ClientMappingsRepresentation]?

        public init(realmMappings: [Keycloak.RoleRepresentation]? = nil, clientMappings: [String: Keycloak.ClientMappingsRepresentation]? = nil) {
            self.realmMappings = realmMappings
            self.clientMappings = clientMappings
        }
    }
}
