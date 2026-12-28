public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorConfigRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var config: [String: String]?

        public init(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.alias = alias
            self.config = config
        }
    }
}
