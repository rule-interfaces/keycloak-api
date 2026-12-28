import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("iconUri")
        public var iconUri: String?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var resources: [Keycloak.ResourceRepresentation]?
        @Named("displayName")
        public var displayName: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            iconUri: String? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            displayName: String? = nil
        ) {
            self.id = id
            self.name = name
            self.iconUri = iconUri
            self.policies = policies
            self.resources = resources
            self.displayName = displayName
        }
    }
}
