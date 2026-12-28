import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var scopes: [String]?
        @Named("scopeAliases")
        public var scopeAliases: [String: [String]]?
        @Named("groupType")
        public var groupType: String?

        public init(type: String? = nil, scopes: [String]? = nil, scopeAliases: [String: [String]]? = nil, groupType: String? = nil) {
            self.type = type
            self.scopes = scopes
            self.scopeAliases = scopeAliases
            self.groupType = groupType
        }
    }
}
