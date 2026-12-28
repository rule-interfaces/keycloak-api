public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        public var rsid: String?
        public var rsname: String?
        public var scopes: [String]?
        public var claims: [String: [String]]?

        public init(rsid: String? = nil, rsname: String? = nil, scopes: [String]? = nil, claims: [String: [String]]? = nil) {
            self.rsid = rsid
            self.rsname = rsname
            self.scopes = scopes
            self.claims = claims
        }
    }
}
