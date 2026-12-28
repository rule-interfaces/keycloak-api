import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        @Named("scopeParamRequired")
        public var scopeParamRequired: Bool?
        public var composite: Bool?
        public var composites: Keycloak.Composites?
        @Named("clientRole")
        public var clientRole: Bool?
        @Named("containerId")
        public var containerId: String?
        public var attributes: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            scopeParamRequired: Bool? = nil,
            composite: Bool? = nil,
            composites: Keycloak.Composites? = nil,
            clientRole: Bool? = nil,
            containerId: String? = nil,
            attributes: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.scopeParamRequired = scopeParamRequired
            self.composite = composite
            self.composites = composites
            self.clientRole = clientRole
            self.containerId = containerId
            self.attributes = attributes
        }
    }
}
