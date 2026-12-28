import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var alias: String?
        public var enabled: Bool?
        public var description: String?
        @Named("redirectUrl")
        public var redirectUrl: String?
        public var attributes: [String: [String]]?
        public var domains: [Keycloak.OrganizationDomainRepresentation]?
        public var members: [Keycloak.MemberRepresentation]?
        @Named("identityProviders")
        public var identityProviders: [Keycloak.IdentityProviderRepresentation]?
        public var groups: [Keycloak.GroupRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            alias: String? = nil,
            enabled: Bool? = nil,
            description: String? = nil,
            redirectUrl: String? = nil,
            attributes: [String: [String]]? = nil,
            domains: [Keycloak.OrganizationDomainRepresentation]? = nil,
            members: [Keycloak.MemberRepresentation]? = nil,
            identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
            groups: [Keycloak.GroupRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.alias = alias
            self.enabled = enabled
            self.description = description
            self.redirectUrl = redirectUrl
            self.attributes = attributes
            self.domains = domains
            self.members = members
            self.identityProviders = identityProviders
            self.groups = groups
        }
    }
}
