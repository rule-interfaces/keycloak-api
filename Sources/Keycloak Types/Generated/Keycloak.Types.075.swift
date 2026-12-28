import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeMappingRepresentation: Hashable, Sendable, JSON.Coded {
        public var `self`: String?
        public var client: String?
        @Named("clientTemplate")
        public var clientTemplate: String?
        @Named("clientScope")
        public var clientScope: String?
        public var roles: [String]?

        public init(self _self: String? = nil, client: String? = nil, clientTemplate: String? = nil, clientScope: String? = nil, roles: [String]? = nil) {
            self.`self` = _self
            self.client = client
            self.clientTemplate = clientTemplate
            self.clientScope = clientScope
            self.roles = roles
        }
    }
}
