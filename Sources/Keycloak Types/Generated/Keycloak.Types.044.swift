import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientInitialAccessPresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var token: String?
        public var timestamp: Int32?
        public var expiration: Int32?
        public var count: Int32?
        @Named("remainingCount")
        public var remainingCount: Int32?

        public init(id: String? = nil, token: String? = nil, timestamp: Int32? = nil, expiration: Int32? = nil, count: Int32? = nil, remainingCount: Int32? = nil) {
            self.id = id
            self.token = token
            self.timestamp = timestamp
            self.expiration = expiration
            self.count = count
            self.remainingCount = remainingCount
        }
    }
}

extension Keycloak.ClientInitialAccessPresentation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "token": token.map { _ in "hidden" } as Any,
                "timestamp": timestamp as Any,
                "expiration": expiration as Any,
                "count": count as Any,
                "remainingCount": remainingCount as Any,
            ],
            displayStyle: .struct
        )
    }
}
