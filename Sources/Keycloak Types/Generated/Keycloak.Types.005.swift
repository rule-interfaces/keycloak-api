import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationExecutionInfoRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var requirement: String?
        @Named("displayName")
        public var displayName: String?
        public var alias: String?
        public var description: String?
        @Named("requirementChoices")
        public var requirementChoices: [String]?
        public var configurable: Bool?
        @Named("authenticationFlow")
        public var authenticationFlow: Bool?
        @Named("providerId")
        public var providerId: String?
        @Named("authenticationConfig")
        public var authenticationConfig: String?
        @Named("flowId")
        public var flowId: String?
        public var level: Int32?
        public var index: Int32?
        public var priority: Int32?

        public init(
            id: String? = nil,
            requirement: String? = nil,
            displayName: String? = nil,
            alias: String? = nil,
            description: String? = nil,
            requirementChoices: [String]? = nil,
            configurable: Bool? = nil,
            authenticationFlow: Bool? = nil,
            providerId: String? = nil,
            authenticationConfig: String? = nil,
            flowId: String? = nil,
            level: Int32? = nil,
            index: Int32? = nil,
            priority: Int32? = nil
        ) {
            self.id = id
            self.requirement = requirement
            self.displayName = displayName
            self.alias = alias
            self.description = description
            self.requirementChoices = requirementChoices
            self.configurable = configurable
            self.authenticationFlow = authenticationFlow
            self.providerId = providerId
            self.authenticationConfig = authenticationConfig
            self.flowId = flowId
            self.level = level
            self.index = index
            self.priority = priority
        }
    }
}
