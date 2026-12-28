import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredActionProviderRepresentation: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        public var enabled: Bool?
        @Named("defaultAction")
        public var defaultAction: Bool?
        public var priority: Int32?
        public var config: [String: String]?

        public init(alias: String? = nil, name: String? = nil, providerId: String? = nil, enabled: Bool? = nil, defaultAction: Bool? = nil, priority: Int32? = nil, config: [String: String]? = nil) {
            self.alias = alias
            self.name = name
            self.providerId = providerId
            self.enabled = enabled
            self.defaultAction = defaultAction
            self.priority = priority
            self.config = config
        }
    }
}
