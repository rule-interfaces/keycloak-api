import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserConsentRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("grantedClientScopes")
        public var grantedClientScopes: [String]?
        @Named("createdDate")
        public var createdDate: Int64?
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Int64?
        @Named("grantedRealmRoles")
        public var grantedRealmRoles: [String]?

        public init(clientId: String? = nil, grantedClientScopes: [String]? = nil, createdDate: Int64? = nil, lastUpdatedDate: Int64? = nil, grantedRealmRoles: [String]? = nil) {
            self.clientId = clientId
            self.grantedClientScopes = grantedClientScopes
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.grantedRealmRoles = grantedRealmRoles
        }
    }
}
