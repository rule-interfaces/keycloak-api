import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationSchema: Hashable, Sendable, JSON.Coded {
        @Named("resourceTypes")
        public var resourceTypes: [String: Keycloak.ResourceType]?

        public init(resourceTypes: [String: Keycloak.ResourceType]? = nil) {
            self.resourceTypes = resourceTypes
        }
    }
}
