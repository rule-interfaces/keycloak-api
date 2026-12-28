import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuedVerifiableCredentialRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("userId")
        public var userId: String?
        @Named("credentialType")
        public var credentialType: String?
        @Named("issuedAt")
        public var issuedAt: Int64?
        @Named("expiresAt")
        public var expiresAt: Int64?
        @Named("clientId")
        public var clientId: String?
        @Named("clientName")
        public var clientName: String?
        @Named("clientBaseUrl")
        public var clientBaseUrl: String?
        public var revision: String?

        public init(
            id: String? = nil,
            userId: String? = nil,
            credentialType: String? = nil,
            issuedAt: Int64? = nil,
            expiresAt: Int64? = nil,
            clientId: String? = nil,
            clientName: String? = nil,
            clientBaseUrl: String? = nil,
            revision: String? = nil
        ) {
            self.id = id
            self.userId = userId
            self.credentialType = credentialType
            self.issuedAt = issuedAt
            self.expiresAt = expiresAt
            self.clientId = clientId
            self.clientName = clientName
            self.clientBaseUrl = clientBaseUrl
            self.revision = revision
        }
    }
}
