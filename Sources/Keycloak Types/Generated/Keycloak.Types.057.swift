import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var verified: Bool?
        @Named("identityProviderAlias")
        public var identityProviderAlias: String?
        @Named("autoRedirect")
        public var autoRedirect: Bool?

        public init(name: String? = nil, verified: Bool? = nil, identityProviderAlias: String? = nil, autoRedirect: Bool? = nil) {
            self.name = name
            self.verified = verified
            self.identityProviderAlias = identityProviderAlias
            self.autoRedirect = autoRedirect
        }
    }
}
