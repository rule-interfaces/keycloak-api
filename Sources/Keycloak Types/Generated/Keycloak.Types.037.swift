import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementPermissionReference: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var resource: String?
        @Named("scopePermissions")
        public var scopePermissions: [String: String]?

        public init(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) {
            self.enabled = enabled
            self.resource = resource
            self.scopePermissions = scopePermissions
        }
    }
}
