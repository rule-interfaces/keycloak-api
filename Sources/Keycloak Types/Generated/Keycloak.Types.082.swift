import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthDetailsRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("realmId")
        public var realmId: String?
        @Named("clientId")
        public var clientId: String?
        @Named("userId")
        public var userId: String?
        @Named("ipAddress")
        public var ipAddress: String?

        public init(realmId: String? = nil, clientId: String? = nil, userId: String? = nil, ipAddress: String? = nil) {
            self.realmId = realmId
            self.clientId = clientId
            self.userId = userId
            self.ipAddress = ipAddress
        }
    }
}
