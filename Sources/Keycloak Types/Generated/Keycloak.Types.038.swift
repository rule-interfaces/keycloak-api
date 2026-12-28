import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSessionRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var username: String?
        @Named("userId")
        public var userId: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var start: Int64?
        @Named("lastAccess")
        public var lastAccess: Int64?
        @Named("rememberMe")
        public var rememberMe: Bool?
        public var clients: [String: String]?
        @Named("transientUser")
        public var transientUser: Bool?

        public init(
            id: String? = nil,
            username: String? = nil,
            userId: String? = nil,
            ipAddress: String? = nil,
            start: Int64? = nil,
            lastAccess: Int64? = nil,
            rememberMe: Bool? = nil,
            clients: [String: String]? = nil,
            transientUser: Bool? = nil
        ) {
            self.id = id
            self.username = username
            self.userId = userId
            self.ipAddress = ipAddress
            self.start = start
            self.lastAccess = lastAccess
            self.rememberMe = rememberMe
            self.clients = clients
            self.transientUser = transientUser
        }
    }
}
