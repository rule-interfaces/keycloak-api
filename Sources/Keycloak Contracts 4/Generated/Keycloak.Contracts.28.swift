import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts4.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var count: KeycloakContracts4.Realms.Users.Count { get }
            var profile: KeycloakContracts4.Realms.Users.Profile { get }
            var configuredUserStorageCredentialTypes: KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes { get }
            var consents: KeycloakContracts4.Realms.Users.Consents { get }
            var credentials: KeycloakContracts4.Realms.Users.Credentials { get }
            var disableCredentialTypes: KeycloakContracts4.Realms.Users.DisableCredentialTypes { get }
            var executeActionsEmail: KeycloakContracts4.Realms.Users.ExecuteActionsEmail { get }
            var federatedIdentity: KeycloakContracts4.Realms.Users.FederatedIdentity { get }
            var federatedIdentityLinks: KeycloakContracts4.Realms.Users.FederatedIdentityLinks { get }
            var groups: KeycloakContracts4.Realms.Users.Groups { get }
            var offlineSessions: KeycloakContracts4.Realms.Users.OfflineSessions { get }
            var resetPassword: KeycloakContracts4.Realms.Users.ResetPassword { get }
            var resetPasswordEmail: KeycloakContracts4.Realms.Users.ResetPasswordEmail { get }
            var roleMappings: KeycloakContracts4.Realms.Users.RoleMappings { get }
            var sendVerifyEmail: KeycloakContracts4.Realms.Users.SendVerifyEmail { get }
            var sessions: KeycloakContracts4.Realms.Users.Sessions { get }
            var unmanagedAttributes: KeycloakContracts4.Realms.Users.UnmanagedAttributes { get }
            func list(realm: String, _ query: KeycloakContracts4.Realms.Users.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.UserRepresentation]
            func create(realm: String, _ request: KeycloakContracts4.Realms.Users.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.Request.GetQuery) async throws(Keycloak.Failure) -> Keycloak.UserRepresentation
            func replace(realm: String, userId: String, _ request: KeycloakContracts4.Realms.Users.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, userId: String) async throws(Keycloak.Failure)
            func impersonation(realm: String, userId: String) async throws(Keycloak.Failure) -> JSON
            func logout(realm: String, userId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.Request.ListQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        HTTP.Body.json(KeycloakContracts4.Realms.Users.Request.Create.self)
    }
}

extension KeycloakContracts4.Realms.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/users/count", "admin/realms/{}/users/profile")
        "admin/realms"
        \.realm
        "users"
        \.userId
        HTTP.Query.form(KeycloakContracts4.Realms.Users.Request.GetQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("admin/realms/{}/users/profile")
        "admin/realms"
        \.realm
        "users"
        \.userId
        HTTP.Body.json(KeycloakContracts4.Realms.Users.Request.Replace.self)
    }
}

extension KeycloakContracts4.Realms.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
    }
}

extension KeycloakContracts4.Realms.Users.Impersonation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "impersonation"
    }
}

extension KeycloakContracts4.Realms.Users.Logout: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "logout"
    }
}

extension KeycloakContracts4.Realms.Users {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        @Named("createdAfter")
        public var createdAfter: String?
        @Named("createdBefore")
        public var createdBefore: String?
        public var email: String?
        @Named("emailVerified")
        public var emailVerified: Bool?
        public var enabled: Bool?
        public var exact: Bool?
        public var first: Int32?
        @Named("firstName")
        public var firstName: String?
        @Named("idpAlias")
        public var idpAlias: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("lastName")
        public var lastName: String?
        public var max: Int32?
        public var q: String?
        public var search: String?
        public var username: String?

        public init(
            briefRepresentation: Bool? = nil,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            enabled: Bool? = nil,
            exact: Bool? = nil,
            first: Int32? = nil,
            firstName: String? = nil,
            idpAlias: String? = nil,
            idpUserId: String? = nil,
            lastName: String? = nil,
            max: Int32? = nil,
            q: String? = nil,
            search: String? = nil,
            username: String? = nil
        ) {
            self.briefRepresentation = briefRepresentation
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.email = email
            self.emailVerified = emailVerified
            self.enabled = enabled
            self.exact = exact
            self.first = first
            self.firstName = firstName
            self.idpAlias = idpAlias
            self.idpUserId = idpUserId
            self.lastName = lastName
            self.max = max
            self.q = q
            self.search = search
            self.username = username
        }
    }
}

extension KeycloakContracts4.Realms.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var username: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var email: String?
        @Named("emailVerified")
        public var emailVerified: Bool?
        public var attributes: [String: [String]]?
        @Named("userProfileMetadata")
        public var userProfileMetadata: Keycloak.UserProfileMetadata?
        public var enabled: Bool?
        public var `self`: String?
        public var origin: String?
        @Named("createdTimestamp")
        public var createdTimestamp: Int64?
        public var totp: Bool?
        @Named("federationLink")
        public var federationLink: String?
        @Named("serviceAccountClientId")
        public var serviceAccountClientId: String?
        public var credentials: [Keycloak.CredentialRepresentation]?
        @Named("disableableCredentialTypes")
        public var disableableCredentialTypes: [String]?
        @Named("requiredActions")
        public var requiredActions: [String]?
        @Named("federatedIdentities")
        public var federatedIdentities: [Keycloak.FederatedIdentityRepresentation]?
        @Named("realmRoles")
        public var realmRoles: [String]?
        @Named("clientRoles")
        public var clientRoles: [String: [String]]?
        @Named("clientConsents")
        public var clientConsents: [Keycloak.UserConsentRepresentation]?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("verifiableCredentials")
        public var verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]?
        @Named("issuedVerifiableCredentials")
        public var issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]?
        @Named("applicationRoles")
        public var applicationRoles: [String: [String]]?
        @Named("socialLinks")
        public var socialLinks: [Keycloak.SocialLinkRepresentation]?
        public var groups: [String]?
        public var access: [String: Bool]?

        public init(
            id: String? = nil,
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            attributes: [String: [String]]? = nil,
            userProfileMetadata: Keycloak.UserProfileMetadata? = nil,
            enabled: Bool? = nil,
            self _self: String? = nil,
            origin: String? = nil,
            createdTimestamp: Int64? = nil,
            totp: Bool? = nil,
            federationLink: String? = nil,
            serviceAccountClientId: String? = nil,
            credentials: [Keycloak.CredentialRepresentation]? = nil,
            disableableCredentialTypes: [String]? = nil,
            requiredActions: [String]? = nil,
            federatedIdentities: [Keycloak.FederatedIdentityRepresentation]? = nil,
            realmRoles: [String]? = nil,
            clientRoles: [String: [String]]? = nil,
            clientConsents: [Keycloak.UserConsentRepresentation]? = nil,
            notBefore: Int32? = nil,
            verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]? = nil,
            issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]? = nil,
            applicationRoles: [String: [String]]? = nil,
            socialLinks: [Keycloak.SocialLinkRepresentation]? = nil,
            groups: [String]? = nil,
            access: [String: Bool]? = nil
        ) {
            self.id = id
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.emailVerified = emailVerified
            self.attributes = attributes
            self.userProfileMetadata = userProfileMetadata
            self.enabled = enabled
            self.`self` = _self
            self.origin = origin
            self.createdTimestamp = createdTimestamp
            self.totp = totp
            self.federationLink = federationLink
            self.serviceAccountClientId = serviceAccountClientId
            self.credentials = credentials
            self.disableableCredentialTypes = disableableCredentialTypes
            self.requiredActions = requiredActions
            self.federatedIdentities = federatedIdentities
            self.realmRoles = realmRoles
            self.clientRoles = clientRoles
            self.clientConsents = clientConsents
            self.notBefore = notBefore
            self.verifiableCredentials = verifiableCredentials
            self.issuedVerifiableCredentials = issuedVerifiableCredentials
            self.applicationRoles = applicationRoles
            self.socialLinks = socialLinks
            self.groups = groups
            self.access = access
        }
    }
}

extension KeycloakContracts4.Realms.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("userProfileMetadata")
        public var userProfileMetadata: Bool?

        public init(userProfileMetadata: Bool? = nil) {
            self.userProfileMetadata = userProfileMetadata
        }
    }
}

extension KeycloakContracts4.Realms.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var username: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var email: String?
        @Named("emailVerified")
        public var emailVerified: Bool?
        public var attributes: [String: [String]]?
        @Named("userProfileMetadata")
        public var userProfileMetadata: Keycloak.UserProfileMetadata?
        public var enabled: Bool?
        public var `self`: String?
        public var origin: String?
        @Named("createdTimestamp")
        public var createdTimestamp: Int64?
        public var totp: Bool?
        @Named("federationLink")
        public var federationLink: String?
        @Named("serviceAccountClientId")
        public var serviceAccountClientId: String?
        public var credentials: [Keycloak.CredentialRepresentation]?
        @Named("disableableCredentialTypes")
        public var disableableCredentialTypes: [String]?
        @Named("requiredActions")
        public var requiredActions: [String]?
        @Named("federatedIdentities")
        public var federatedIdentities: [Keycloak.FederatedIdentityRepresentation]?
        @Named("realmRoles")
        public var realmRoles: [String]?
        @Named("clientRoles")
        public var clientRoles: [String: [String]]?
        @Named("clientConsents")
        public var clientConsents: [Keycloak.UserConsentRepresentation]?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("verifiableCredentials")
        public var verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]?
        @Named("issuedVerifiableCredentials")
        public var issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]?
        @Named("applicationRoles")
        public var applicationRoles: [String: [String]]?
        @Named("socialLinks")
        public var socialLinks: [Keycloak.SocialLinkRepresentation]?
        public var groups: [String]?
        public var access: [String: Bool]?

        public init(
            id: String? = nil,
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            attributes: [String: [String]]? = nil,
            userProfileMetadata: Keycloak.UserProfileMetadata? = nil,
            enabled: Bool? = nil,
            self _self: String? = nil,
            origin: String? = nil,
            createdTimestamp: Int64? = nil,
            totp: Bool? = nil,
            federationLink: String? = nil,
            serviceAccountClientId: String? = nil,
            credentials: [Keycloak.CredentialRepresentation]? = nil,
            disableableCredentialTypes: [String]? = nil,
            requiredActions: [String]? = nil,
            federatedIdentities: [Keycloak.FederatedIdentityRepresentation]? = nil,
            realmRoles: [String]? = nil,
            clientRoles: [String: [String]]? = nil,
            clientConsents: [Keycloak.UserConsentRepresentation]? = nil,
            notBefore: Int32? = nil,
            verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]? = nil,
            issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]? = nil,
            applicationRoles: [String: [String]]? = nil,
            socialLinks: [Keycloak.SocialLinkRepresentation]? = nil,
            groups: [String]? = nil,
            access: [String: Bool]? = nil
        ) {
            self.id = id
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.emailVerified = emailVerified
            self.attributes = attributes
            self.userProfileMetadata = userProfileMetadata
            self.enabled = enabled
            self.`self` = _self
            self.origin = origin
            self.createdTimestamp = createdTimestamp
            self.totp = totp
            self.federationLink = federationLink
            self.serviceAccountClientId = serviceAccountClientId
            self.credentials = credentials
            self.disableableCredentialTypes = disableableCredentialTypes
            self.requiredActions = requiredActions
            self.federatedIdentities = federatedIdentities
            self.realmRoles = realmRoles
            self.clientRoles = clientRoles
            self.clientConsents = clientConsents
            self.notBefore = notBefore
            self.verifiableCredentials = verifiableCredentials
            self.issuedVerifiableCredentials = issuedVerifiableCredentials
            self.applicationRoles = applicationRoles
            self.socialLinks = socialLinks
            self.groups = groups
            self.access = access
        }
    }
}
