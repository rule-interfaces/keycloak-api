public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredActionConfigInfoRepresentation: Hashable, Sendable, JSON.Coded {
        public var properties: [Keycloak.ConfigPropertyRepresentation]?

        public init(properties: [Keycloak.ConfigPropertyRepresentation]? = nil) {
            self.properties = properties
        }
    }
}
