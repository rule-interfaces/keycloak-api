public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Composites: Hashable, Sendable, JSON.Coded {
        public var realm: [String]?
        public var client: [String: [String]]?
        public var application: [String: [String]]?

        public init(realm: [String]? = nil, client: [String: [String]]? = nil, application: [String: [String]]? = nil) {
            self.realm = realm
            self.client = client
            self.application = application
        }
    }
}
