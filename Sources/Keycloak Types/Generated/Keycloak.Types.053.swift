public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeysMetadataRepresentation: Hashable, Sendable, JSON.Coded {
        public var active: [String: String]?
        public var keys: [Keycloak.KeyMetadataRepresentation]?

        public init(active: [String: String]? = nil, keys: [Keycloak.KeyMetadataRepresentation]? = nil) {
            self.active = active
            self.keys = keys
        }
    }
}
