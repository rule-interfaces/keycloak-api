import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var time: Int64?
        public var type: String?
        @Named("realmId")
        public var realmId: String?
        @Named("clientId")
        public var clientId: String?
        @Named("userId")
        public var userId: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var error: String?
        public var details: [String: String]?

        public init(
            id: String? = nil,
            time: Int64? = nil,
            type: String? = nil,
            realmId: String? = nil,
            clientId: String? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            ipAddress: String? = nil,
            error: String? = nil,
            details: [String: String]? = nil
        ) {
            self.id = id
            self.time = time
            self.type = type
            self.realmId = realmId
            self.clientId = clientId
            self.userId = userId
            self.sessionId = sessionId
            self.ipAddress = ipAddress
            self.error = error
            self.details = details
        }
    }
}
