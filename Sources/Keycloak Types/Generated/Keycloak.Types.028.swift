public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyProviderRepresentation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var group: String?
        public var description: String?
        public var code: String?

        public init(type: String? = nil, name: String? = nil, group: String? = nil, description: String? = nil, code: String? = nil) {
            self.type = type
            self.name = name
            self.group = group
            self.description = description
            self.code = code
        }
    }
}
