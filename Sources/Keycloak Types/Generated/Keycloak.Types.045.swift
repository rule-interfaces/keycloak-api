import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientInitialAccessCreatePresentation: Hashable, Sendable, JSON.Coded {
        public var expiration: Int32?
        public var count: Int32?
        @Named("webOrigins")
        public var webOrigins: [String]?

        public init(expiration: Int32? = nil, count: Int32? = nil, webOrigins: [String]? = nil) {
            self.expiration = expiration
            self.count = count
            self.webOrigins = webOrigins
        }
    }
}
