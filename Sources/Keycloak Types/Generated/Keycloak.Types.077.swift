import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFederationMapperRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("federationProviderDisplayName")
        public var federationProviderDisplayName: String?
        @Named("federationMapperType")
        public var federationMapperType: String?
        public var config: [String: String]?

        public init(id: String? = nil, name: String? = nil, federationProviderDisplayName: String? = nil, federationMapperType: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.name = name
            self.federationProviderDisplayName = federationProviderDisplayName
            self.federationMapperType = federationMapperType
            self.config = config
        }
    }
}
