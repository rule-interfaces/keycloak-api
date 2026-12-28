import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialLinkRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("socialProvider")
        public var socialProvider: String?
        @Named("socialUserId")
        public var socialUserId: String?
        @Named("socialUsername")
        public var socialUsername: String?

        public init(socialProvider: String? = nil, socialUserId: String? = nil, socialUsername: String? = nil) {
            self.socialProvider = socialProvider
            self.socialUserId = socialUserId
            self.socialUsername = socialUsername
        }
    }
}
