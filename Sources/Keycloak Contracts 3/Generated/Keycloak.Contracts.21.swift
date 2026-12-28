import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var export: KeycloakContracts3.Realms.IdentityProvider.Instances.Export { get }
            var management: KeycloakContracts3.Realms.IdentityProvider.Instances.Management { get }
            var mapperTypes: KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes { get }
            var mappers: KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers { get }
            var reloadKeys: KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys { get }
            func list(realm: String, _ query: KeycloakContracts3.Realms.IdentityProvider.Instances.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderRepresentation]
            func create(realm: String, _ request: KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> Keycloak.IdentityProviderRepresentation
            func replace(realm: String, alias: String, _ request: KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, alias: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        HTTP.Query.form(KeycloakContracts3.Realms.IdentityProvider.Instances.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "identity-provider/instances"
        HTTP.Body.json(KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        HTTP.Body.json(KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances {
    public enum Request {}
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var capability: String?
        public var first: Int32?
        public var max: Int32?
        @Named("realmOnly")
        public var realmOnly: Bool?
        public var search: String?
        public var type: String?

        public init(briefRepresentation: Bool? = nil, capability: String? = nil, first: Int32? = nil, max: Int32? = nil, realmOnly: Bool? = nil, search: String? = nil, type: String? = nil) {
            self.briefRepresentation = briefRepresentation
            self.capability = capability
            self.first = first
            self.max = max
            self.realmOnly = realmOnly
            self.search = search
            self.type = type
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
