import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFlowRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        @Named("topLevel")
        public var topLevel: Bool?
        @Named("builtIn")
        public var builtIn: Bool?
        @Named("authenticationExecutions")
        public var authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]?

        public init(
            id: String? = nil,
            alias: String? = nil,
            description: String? = nil,
            providerId: String? = nil,
            topLevel: Bool? = nil,
            builtIn: Bool? = nil,
            authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]? = nil
        ) {
            self.id = id
            self.alias = alias
            self.description = description
            self.providerId = providerId
            self.topLevel = topLevel
            self.builtIn = builtIn
            self.authenticationExecutions = authenticationExecutions
        }
    }
}
