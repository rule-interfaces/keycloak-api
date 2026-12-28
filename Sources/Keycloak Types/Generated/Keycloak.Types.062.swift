import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederatedIdentityRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("identityProvider")
        public var identityProvider: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?

        public init(identityProvider: String? = nil, userId: String? = nil, userName: String? = nil) {
            self.identityProvider = identityProvider
            self.userId = userId
            self.userName = userName
        }
    }
}
