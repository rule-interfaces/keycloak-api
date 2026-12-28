public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredActionConfigRepresentation: Hashable, Sendable, JSON.Coded {
        public var config: [String: String]?

        public init(config: [String: String]? = nil) {
            self.config = config
        }
    }
}
