public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyConfig: Hashable, Sendable, JSON.Coded {
        public var applicable: Bool?
        public var value: JSON?

        public init(applicable: Bool? = nil, value: JSON? = nil) {
            self.applicable = applicable
            self.value = value
        }
    }
}
