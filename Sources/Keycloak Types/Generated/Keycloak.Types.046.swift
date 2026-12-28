import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        @Named("providerType")
        public var providerType: String?
        @Named("parentId")
        public var parentId: String?
        @Named("subType")
        public var subType: String?
        public var config: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            providerId: String? = nil,
            providerType: String? = nil,
            parentId: String? = nil,
            subType: String? = nil,
            config: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.providerId = providerId
            self.providerType = providerType
            self.parentId = parentId
            self.subType = subType
            self.config = config
        }
    }
}
