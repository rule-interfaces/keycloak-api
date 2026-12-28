public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTypeRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var provider: String?
        public var parent: String?
        public var config: [String: Keycloak.PropertyConfig]?

        public init(name: String? = nil, provider: String? = nil, parent: String? = nil, config: [String: Keycloak.PropertyConfig]? = nil) {
            self.name = name
            self.provider = provider
            self.parent = parent
            self.config = config
        }
    }
}
