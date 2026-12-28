import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationExecutionRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorConfig")
        public var authenticatorConfig: String?
        public var authenticator: String?
        @Named("authenticatorFlow")
        public var authenticatorFlow: Bool?
        public var requirement: String?
        public var priority: Int32?
        @Named("autheticatorFlow")
        public var autheticatorFlow: Bool?
        public var id: String?
        @Named("flowId")
        public var flowId: String?
        @Named("parentFlow")
        public var parentFlow: String?

        public init(
            authenticatorConfig: String? = nil,
            authenticator: String? = nil,
            authenticatorFlow: Bool? = nil,
            requirement: String? = nil,
            priority: Int32? = nil,
            autheticatorFlow: Bool? = nil,
            id: String? = nil,
            flowId: String? = nil,
            parentFlow: String? = nil
        ) {
            self.authenticatorConfig = authenticatorConfig
            self.authenticator = authenticator
            self.authenticatorFlow = authenticatorFlow
            self.requirement = requirement
            self.priority = priority
            self.autheticatorFlow = autheticatorFlow
            self.id = id
            self.flowId = flowId
            self.parentFlow = parentFlow
        }
    }
}
