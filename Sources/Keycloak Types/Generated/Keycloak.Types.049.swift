import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderMapperTypeRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var category: String?
        @Named("helpText")
        public var helpText: String?
        public var properties: [Keycloak.ConfigPropertyRepresentation]?

        public init(id: String? = nil, name: String? = nil, category: String? = nil, helpText: String? = nil, properties: [Keycloak.ConfigPropertyRepresentation]? = nil) {
            self.id = id
            self.name = name
            self.category = category
            self.helpText = helpText
            self.properties = properties
        }
    }
}
