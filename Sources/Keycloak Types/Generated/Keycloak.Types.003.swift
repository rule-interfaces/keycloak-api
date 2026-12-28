import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorConfigInfoRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        @Named("helpText")
        public var helpText: String?
        public var properties: [Keycloak.ConfigPropertyRepresentation]?

        public init(name: String? = nil, providerId: String? = nil, helpText: String? = nil, properties: [Keycloak.ConfigPropertyRepresentation]? = nil) {
            self.name = name
            self.providerId = providerId
            self.helpText = helpText
            self.properties = properties
        }
    }
}
