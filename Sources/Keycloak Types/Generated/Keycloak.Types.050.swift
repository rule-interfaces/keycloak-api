import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderMapperRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("identityProviderAlias")
        public var identityProviderAlias: String?
        @Named("identityProviderMapper")
        public var identityProviderMapper: String?
        public var config: [String: String]?

        public init(id: String? = nil, name: String? = nil, identityProviderAlias: String? = nil, identityProviderMapper: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.name = name
            self.identityProviderAlias = identityProviderAlias
            self.identityProviderMapper = identityProviderMapper
            self.config = config
        }
    }
}
