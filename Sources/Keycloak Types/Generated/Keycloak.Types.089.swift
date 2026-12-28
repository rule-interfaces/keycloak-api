public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        public var verifyCaller: Bool?

        public init(roles: [String]? = nil, verifyCaller: Bool? = nil) {
            self.roles = roles
            self.verifyCaller = verifyCaller
        }
    }
}
