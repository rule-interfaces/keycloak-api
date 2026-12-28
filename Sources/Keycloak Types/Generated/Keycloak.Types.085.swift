public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMappingsRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var client: String?
        public var mappings: [Keycloak.RoleRepresentation]?

        public init(id: String? = nil, client: String? = nil, mappings: [Keycloak.RoleRepresentation]? = nil) {
            self.id = id
            self.client = client
            self.mappings = mappings
        }
    }
}
