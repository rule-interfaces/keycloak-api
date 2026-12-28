import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentTypeRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("helpText")
        public var helpText: String?
        public var properties: [Keycloak.ConfigPropertyRepresentation]?
        @Named("clientProperties")
        public var clientProperties: [Keycloak.ConfigPropertyRepresentation]?
        public var metadata: JSON?

        public init(
            id: String? = nil,
            helpText: String? = nil,
            properties: [Keycloak.ConfigPropertyRepresentation]? = nil,
            clientProperties: [Keycloak.ConfigPropertyRepresentation]? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.helpText = helpText
            self.properties = properties
            self.clientProperties = clientProperties
            self.metadata = metadata
        }
    }
}
