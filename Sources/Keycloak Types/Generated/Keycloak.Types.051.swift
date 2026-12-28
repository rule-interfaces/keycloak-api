import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderRepresentation: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        @Named("displayName")
        public var displayName: String?
        @Named("internalId")
        public var internalId: String?
        @Named("providerId")
        public var providerId: String?
        public var enabled: Bool?
        @Named("updateProfileFirstLoginMode")
        public var updateProfileFirstLoginMode: String?
        @Named("trustEmail")
        public var trustEmail: Bool?
        @Named("storeToken")
        public var storeToken: Bool?
        @Named("addReadTokenRoleOnCreate")
        public var addReadTokenRoleOnCreate: Bool?
        @Named("authenticateByDefault")
        public var authenticateByDefault: Bool?
        @Named("linkOnly")
        public var linkOnly: Bool?
        @Named("hideOnLogin")
        public var hideOnLogin: Bool?
        @Named("firstBrokerLoginFlowAlias")
        public var firstBrokerLoginFlowAlias: String?
        @Named("postBrokerLoginFlowAlias")
        public var postBrokerLoginFlowAlias: String?
        @Named("organizationLinks")
        public var organizationLinks: [Keycloak.OrganizationIdentityProviderLinkRepresentation]?
        public var config: [String: String]?
        public var types: [String]?
        @Named("updateProfileFirstLogin")
        public var updateProfileFirstLogin: Bool?
        @Named("organizationId")
        public var organizationId: String?

        public init(
            alias: String? = nil,
            displayName: String? = nil,
            internalId: String? = nil,
            providerId: String? = nil,
            enabled: Bool? = nil,
            updateProfileFirstLoginMode: String? = nil,
            trustEmail: Bool? = nil,
            storeToken: Bool? = nil,
            addReadTokenRoleOnCreate: Bool? = nil,
            authenticateByDefault: Bool? = nil,
            linkOnly: Bool? = nil,
            hideOnLogin: Bool? = nil,
            firstBrokerLoginFlowAlias: String? = nil,
            postBrokerLoginFlowAlias: String? = nil,
            organizationLinks: [Keycloak.OrganizationIdentityProviderLinkRepresentation]? = nil,
            config: [String: String]? = nil,
            types: [String]? = nil,
            updateProfileFirstLogin: Bool? = nil,
            organizationId: String? = nil
        ) {
            self.alias = alias
            self.displayName = displayName
            self.internalId = internalId
            self.providerId = providerId
            self.enabled = enabled
            self.updateProfileFirstLoginMode = updateProfileFirstLoginMode
            self.trustEmail = trustEmail
            self.storeToken = storeToken
            self.addReadTokenRoleOnCreate = addReadTokenRoleOnCreate
            self.authenticateByDefault = authenticateByDefault
            self.linkOnly = linkOnly
            self.hideOnLogin = hideOnLogin
            self.firstBrokerLoginFlowAlias = firstBrokerLoginFlowAlias
            self.postBrokerLoginFlowAlias = postBrokerLoginFlowAlias
            self.organizationLinks = organizationLinks
            self.config = config
            self.types = types
            self.updateProfileFirstLogin = updateProfileFirstLogin
            self.organizationId = organizationId
        }
    }
}
