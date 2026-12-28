import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserVerifiableCredentialRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("credentialScopeName")
        public var credentialScopeName: String?
        @Named("credentialConfigurationId")
        public var credentialConfigurationId: String?
        public var revision: String?
        @Named("createdDate")
        public var createdDate: Int64?
        @Named("updatedDate")
        public var updatedDate: Int64?
        @Named("userAttributes")
        public var userAttributes: [String: [String]]?

        public init(
            credentialScopeName: String? = nil,
            credentialConfigurationId: String? = nil,
            revision: String? = nil,
            createdDate: Int64? = nil,
            updatedDate: Int64? = nil,
            userAttributes: [String: [String]]? = nil
        ) {
            self.credentialScopeName = credentialScopeName
            self.credentialConfigurationId = credentialConfigurationId
            self.revision = revision
            self.createdDate = createdDate
            self.updatedDate = updatedDate
            self.userAttributes = userAttributes
        }
    }
}
