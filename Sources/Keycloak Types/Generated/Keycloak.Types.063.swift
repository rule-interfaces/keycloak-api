import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederatedIdentityLinkRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("identityProvider")
        public var identityProvider: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("providerId")
        public var providerId: String?
        @Named("displayName")
        public var displayName: String?
        public var social: Bool?

        public init(identityProvider: String? = nil, userId: String? = nil, userName: String? = nil, providerId: String? = nil, displayName: String? = nil, social: Bool? = nil) {
            self.identityProvider = identityProvider
            self.userId = userId
            self.userName = userName
            self.providerId = providerId
            self.displayName = displayName
            self.social = social
        }
    }
}
