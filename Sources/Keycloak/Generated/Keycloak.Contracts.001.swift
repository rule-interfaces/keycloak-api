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
public import Keycloak_Contracts_1
public import Keycloak_Contracts_2
public import Keycloak_Contracts_3
public import Keycloak_Contracts_4
public import Keycloak_Types

extension KeycloakContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realms: Realms.Interface, Sendable {
        public protocol Interface {
            var adminEvents: KeycloakContracts1.Realms.AdminEvents { get }
            var attackDetection: KeycloakContracts1.Realms.AttackDetection { get }
            var authentication: KeycloakContracts1.Realms.Authentication { get }
            var clientPolicies: KeycloakContracts1.Realms.ClientPolicies { get }
            var clientRegistrationPolicy: KeycloakContracts1.Realms.ClientRegistrationPolicy { get }
            var clientScopes: KeycloakContracts1.Realms.ClientScopes { get }
            var clientSessionStats: KeycloakContracts1.Realms.ClientSessionStats { get }
            var clientTemplates: KeycloakContracts1.Realms.ClientTemplates { get }
            var clientTypes: KeycloakContracts1.Realms.ClientTypes { get }
            var clients: KeycloakContracts2.Realms.Clients { get }
            var clientsInitialAccess: KeycloakContracts2.Realms.ClientsInitialAccess { get }
            var components: KeycloakContracts2.Realms.Components { get }
            var credentialRegistrators: KeycloakContracts2.Realms.CredentialRegistrators { get }
            var defaultDefaultClientScopes: KeycloakContracts2.Realms.DefaultDefaultClientScopes { get }
            var defaultGroups: KeycloakContracts2.Realms.DefaultGroups { get }
            var defaultOptionalClientScopes: KeycloakContracts2.Realms.DefaultOptionalClientScopes { get }
            var events: KeycloakContracts2.Realms.Events { get }
            var groupByPath: KeycloakContracts2.Realms.GroupByPath { get }
            var groups: KeycloakContracts3.Realms.Groups { get }
            var identityProvider: KeycloakContracts3.Realms.IdentityProvider { get }
            var keys: KeycloakContracts3.Realms.Keys { get }
            var localization: KeycloakContracts3.Realms.Localization { get }
            var organizations: KeycloakContracts3.Realms.Organizations { get }
            var roles: KeycloakContracts3.Realms.Roles { get }
            var rolesById: KeycloakContracts3.Realms.RolesById { get }
            var sessions: KeycloakContracts3.Realms.Sessions { get }
            var users: KeycloakContracts4.Realms.Users { get }
            var usersManagementPermissions: KeycloakContracts4.Realms.UsersManagementPermissions { get }
            var workflows: KeycloakContracts4.Realms.Workflows { get }
            func list(_ query: KeycloakContracts.API.Realms.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.RealmRepresentation]
            func create(_ request: KeycloakContracts.API.Realms.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.RealmRepresentation
            func replace(realm: String, _ request: KeycloakContracts.API.Realms.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String) async throws(Keycloak.Failure)
            func clientDescriptionConverter(realm: String, _ request: String) async throws(Keycloak.Failure) -> Keycloak.ClientRepresentation
            func logoutAll(realm: String) async throws(Keycloak.Failure) -> Keycloak.GlobalRequestResult
            func partialExport(realm: String, _ query: KeycloakContracts.API.Realms.Request.PartialExportQuery) async throws(Keycloak.Failure) -> Keycloak.RealmRepresentation
            func partialImport(realm: String, _ request: JSON) async throws(Keycloak.Failure) -> JSON
            func pushRevocation(realm: String) async throws(Keycloak.Failure) -> Keycloak.GlobalRequestResult
            func testSmtpConnection(realm: String, _ request: [String: String]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts.API.Realms: HTTP.Interface {}

extension KeycloakContracts.API.Realms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        HTTP.Query.form(KeycloakContracts.API.Realms.Request.ListQuery.self)
    }
}

extension KeycloakContracts.API.Realms.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        HTTP.Body.json(KeycloakContracts.API.Realms.Request.Create.self)
    }
}

extension KeycloakContracts.API.Realms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
    }
}

extension KeycloakContracts.API.Realms.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        HTTP.Body.json(KeycloakContracts.API.Realms.Request.Replace.self)
    }
}

extension KeycloakContracts.API.Realms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
    }
}

extension KeycloakContracts.API.Realms.ClientDescriptionConverter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "client-description-converter"
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}

extension KeycloakContracts.API.Realms.LogoutAll: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "logout-all"
    }
}

extension KeycloakContracts.API.Realms.PartialExport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "partial-export"
        HTTP.Query.form(KeycloakContracts.API.Realms.Request.PartialExportQuery.self)
    }
}

extension KeycloakContracts.API.Realms.PartialImport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "partialImport"
        HTTP.Body.json(JSON.self)
    }
}

extension KeycloakContracts.API.Realms.PushRevocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "push-revocation"
    }
}

extension KeycloakContracts.API.Realms.TestSmtpConnection: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "testSMTPConnection"
        HTTP.Body.json([String: String].self)
    }
}

extension KeycloakContracts.API.Realms {
    public enum Request {}
}

extension KeycloakContracts.API.Realms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?

        public init(briefRepresentation: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
        }
    }
}

extension KeycloakContracts.API.Realms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var realm: String?
        @Named("displayName")
        public var displayName: String?
        @Named("displayNameHtml")
        public var displayNameHtml: String?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("defaultSignatureAlgorithm")
        public var defaultSignatureAlgorithm: String?
        @Named("revokeRefreshToken")
        public var revokeRefreshToken: Bool?
        @Named("refreshTokenMaxReuse")
        public var refreshTokenMaxReuse: Int32?
        @Named("accessTokenLifespan")
        public var accessTokenLifespan: Int32?
        @Named("accessTokenLifespanForImplicitFlow")
        public var accessTokenLifespanForImplicitFlow: Int32?
        @Named("ssoSessionIdleTimeout")
        public var ssoSessionIdleTimeout: Int32?
        @Named("ssoSessionMaxLifespan")
        public var ssoSessionMaxLifespan: Int32?
        @Named("ssoSessionIdleTimeoutRememberMe")
        public var ssoSessionIdleTimeoutRememberMe: Int32?
        @Named("ssoSessionMaxLifespanRememberMe")
        public var ssoSessionMaxLifespanRememberMe: Int32?
        @Named("offlineSessionIdleTimeout")
        public var offlineSessionIdleTimeout: Int32?
        @Named("offlineSessionMaxLifespanEnabled")
        public var offlineSessionMaxLifespanEnabled: Bool?
        @Named("offlineSessionMaxLifespan")
        public var offlineSessionMaxLifespan: Int32?
        @Named("clientSessionIdleTimeout")
        public var clientSessionIdleTimeout: Int32?
        @Named("clientSessionMaxLifespan")
        public var clientSessionMaxLifespan: Int32?
        @Named("clientOfflineSessionIdleTimeout")
        public var clientOfflineSessionIdleTimeout: Int32?
        @Named("clientOfflineSessionMaxLifespan")
        public var clientOfflineSessionMaxLifespan: Int32?
        @Named("accessCodeLifespan")
        public var accessCodeLifespan: Int32?
        @Named("accessCodeLifespanUserAction")
        public var accessCodeLifespanUserAction: Int32?
        @Named("accessCodeLifespanLogin")
        public var accessCodeLifespanLogin: Int32?
        @Named("actionTokenGeneratedByAdminLifespan")
        public var actionTokenGeneratedByAdminLifespan: Int32?
        @Named("actionTokenGeneratedByUserLifespan")
        public var actionTokenGeneratedByUserLifespan: Int32?
        @Named("oauth2DeviceCodeLifespan")
        public var oauth2DeviceCodeLifespan: Int32?
        @Named("oauth2DevicePollingInterval")
        public var oauth2DevicePollingInterval: Int32?
        public var enabled: Bool?
        @Named("sslRequired")
        public var sslRequired: String?
        @Named("passwordCredentialGrantAllowed")
        public var passwordCredentialGrantAllowed: Bool?
        @Named("registrationAllowed")
        public var registrationAllowed: Bool?
        @Named("registrationEmailAsUsername")
        public var registrationEmailAsUsername: Bool?
        @Named("rememberMe")
        public var rememberMe: Bool?
        @Named("verifyEmail")
        public var verifyEmail: Bool?
        @Named("loginWithEmailAllowed")
        public var loginWithEmailAllowed: Bool?
        @Named("duplicateEmailsAllowed")
        public var duplicateEmailsAllowed: Bool?
        @Named("resetPasswordAllowed")
        public var resetPasswordAllowed: Bool?
        @Named("editUsernameAllowed")
        public var editUsernameAllowed: Bool?
        @Named("userCacheEnabled")
        public var userCacheEnabled: Bool?
        @Named("realmCacheEnabled")
        public var realmCacheEnabled: Bool?
        @Named("bruteForceProtected")
        public var bruteForceProtected: Bool?
        @Named("permanentLockout")
        public var permanentLockout: Bool?
        @Named("maxTemporaryLockouts")
        public var maxTemporaryLockouts: Int32?
        @Named("bruteForceStrategy")
        public var bruteForceStrategy: KeycloakContracts.API.Realms.Request.Create.BruteForceStrategy?
        @Named("maxFailureWaitSeconds")
        public var maxFailureWaitSeconds: Int32?
        @Named("minimumQuickLoginWaitSeconds")
        public var minimumQuickLoginWaitSeconds: Int32?
        @Named("waitIncrementSeconds")
        public var waitIncrementSeconds: Int32?
        @Named("quickLoginCheckMilliSeconds")
        public var quickLoginCheckMilliSeconds: Int64?
        @Named("maxDeltaTimeSeconds")
        public var maxDeltaTimeSeconds: Int32?
        @Named("failureFactor")
        public var failureFactor: Int32?
        @Named("maxSecondaryAuthFailures")
        public var maxSecondaryAuthFailures: Int32?
        @Named("privateKey")
        public var privateKey: String?
        @Named("publicKey")
        public var publicKey: String?
        public var certificate: String?
        @Named("codeSecret")
        public var codeSecret: String?
        public var roles: Keycloak.RolesRepresentation?
        public var groups: [Keycloak.GroupRepresentation]?
        @Named("defaultRoles")
        public var defaultRoles: [String]?
        @Named("defaultRole")
        public var defaultRole: Keycloak.RoleRepresentation?
        @Named("adminPermissionsClient")
        public var adminPermissionsClient: Keycloak.ClientRepresentation?
        @Named("defaultGroups")
        public var defaultGroups: [String]?
        @Named("requiredCredentials")
        public var requiredCredentials: [String]?
        @Named("passwordPolicy")
        public var passwordPolicy: String?
        @Named("otpPolicyType")
        public var otpPolicyType: String?
        @Named("otpPolicyAlgorithm")
        public var otpPolicyAlgorithm: String?
        @Named("otpPolicyInitialCounter")
        public var otpPolicyInitialCounter: Int32?
        @Named("otpPolicyDigits")
        public var otpPolicyDigits: Int32?
        @Named("otpPolicyLookAheadWindow")
        public var otpPolicyLookAheadWindow: Int32?
        @Named("otpPolicyPeriod")
        public var otpPolicyPeriod: Int32?
        @Named("otpPolicyCodeReusable")
        public var otpPolicyCodeReusable: Bool?
        @Named("otpSupportedApplications")
        public var otpSupportedApplications: [String]?
        @Named("localizationTexts")
        public var localizationTexts: [String: [String: String]]?
        @Named("webAuthnPolicyRpEntityName")
        public var webAuthnPolicyRpEntityName: String?
        @Named("webAuthnPolicySignatureAlgorithms")
        public var webAuthnPolicySignatureAlgorithms: [String]?
        @Named("webAuthnPolicyRpId")
        public var webAuthnPolicyRpId: String?
        @Named("webAuthnPolicyAttestationConveyancePreference")
        public var webAuthnPolicyAttestationConveyancePreference: String?
        @Named("webAuthnPolicyAuthenticatorAttachment")
        public var webAuthnPolicyAuthenticatorAttachment: String?
        @Named("webAuthnPolicyRequireResidentKey")
        public var webAuthnPolicyRequireResidentKey: String?
        @Named("webAuthnPolicyResidentKey")
        public var webAuthnPolicyResidentKey: String?
        @Named("webAuthnPolicyUserVerificationRequirement")
        public var webAuthnPolicyUserVerificationRequirement: String?
        @Named("webAuthnPolicyCreateTimeout")
        public var webAuthnPolicyCreateTimeout: Int32?
        @Named("webAuthnPolicyAvoidSameAuthenticatorRegister")
        public var webAuthnPolicyAvoidSameAuthenticatorRegister: Bool?
        @Named("webAuthnPolicyAcceptableAaguids")
        public var webAuthnPolicyAcceptableAaguids: [String]?
        @Named("webAuthnPolicyExtraOrigins")
        public var webAuthnPolicyExtraOrigins: [String]?
        @Named("webAuthnPolicyPasswordlessRpEntityName")
        public var webAuthnPolicyPasswordlessRpEntityName: String?
        @Named("webAuthnPolicyPasswordlessSignatureAlgorithms")
        public var webAuthnPolicyPasswordlessSignatureAlgorithms: [String]?
        @Named("webAuthnPolicyPasswordlessRpId")
        public var webAuthnPolicyPasswordlessRpId: String?
        @Named("webAuthnPolicyPasswordlessAttestationConveyancePreference")
        public var webAuthnPolicyPasswordlessAttestationConveyancePreference: String?
        @Named("webAuthnPolicyPasswordlessAuthenticatorAttachment")
        public var webAuthnPolicyPasswordlessAuthenticatorAttachment: String?
        @Named("webAuthnPolicyPasswordlessRequireResidentKey")
        public var webAuthnPolicyPasswordlessRequireResidentKey: String?
        @Named("webAuthnPolicyPasswordlessResidentKey")
        public var webAuthnPolicyPasswordlessResidentKey: String?
        @Named("webAuthnPolicyPasswordlessUserVerificationRequirement")
        public var webAuthnPolicyPasswordlessUserVerificationRequirement: String?
        @Named("webAuthnPolicyPasswordlessCreateTimeout")
        public var webAuthnPolicyPasswordlessCreateTimeout: Int32?
        @Named("webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister")
        public var webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister: Bool?
        @Named("webAuthnPolicyPasswordlessAcceptableAaguids")
        public var webAuthnPolicyPasswordlessAcceptableAaguids: [String]?
        @Named("webAuthnPolicyPasswordlessExtraOrigins")
        public var webAuthnPolicyPasswordlessExtraOrigins: [String]?
        @Named("webAuthnPolicyPasswordlessPasskeysEnabled")
        public var webAuthnPolicyPasswordlessPasskeysEnabled: Bool?
        @Named("webAuthnPolicyPasswordlessMediation")
        public var webAuthnPolicyPasswordlessMediation: String?
        @Named("clientProfiles")
        public var clientProfiles: Keycloak.ClientProfilesRepresentation?
        @Named("clientPolicies")
        public var clientPolicies: Keycloak.ClientPoliciesRepresentation?
        public var users: [Keycloak.UserRepresentation]?
        @Named("federatedUsers")
        public var federatedUsers: [Keycloak.UserRepresentation]?
        @Named("scopeMappings")
        public var scopeMappings: [Keycloak.ScopeMappingRepresentation]?
        @Named("clientScopeMappings")
        public var clientScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]?
        public var clients: [Keycloak.ClientRepresentation]?
        @Named("clientScopes")
        public var clientScopes: [Keycloak.ClientScopeRepresentation]?
        @Named("defaultDefaultClientScopes")
        public var defaultDefaultClientScopes: [String]?
        @Named("defaultOptionalClientScopes")
        public var defaultOptionalClientScopes: [String]?
        @Named("browserSecurityHeaders")
        public var browserSecurityHeaders: [String: String]?
        @Named("smtpServer")
        public var smtpServer: [String: String]?
        @Named("userFederationProviders")
        public var userFederationProviders: [Keycloak.UserFederationProviderRepresentation]?
        @Named("userFederationMappers")
        public var userFederationMappers: [Keycloak.UserFederationMapperRepresentation]?
        @Named("loginTheme")
        public var loginTheme: String?
        @Named("accountTheme")
        public var accountTheme: String?
        @Named("adminTheme")
        public var adminTheme: String?
        @Named("emailTheme")
        public var emailTheme: String?
        @Named("eventsEnabled")
        public var eventsEnabled: Bool?
        @Named("eventsExpiration")
        public var eventsExpiration: Int64?
        @Named("eventsListeners")
        public var eventsListeners: [String]?
        @Named("enabledEventTypes")
        public var enabledEventTypes: [String]?
        @Named("adminEventsEnabled")
        public var adminEventsEnabled: Bool?
        @Named("adminEventsDetailsEnabled")
        public var adminEventsDetailsEnabled: Bool?
        @Named("identityProviders")
        public var identityProviders: [Keycloak.IdentityProviderRepresentation]?
        @Named("identityProviderMappers")
        public var identityProviderMappers: [Keycloak.IdentityProviderMapperRepresentation]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?
        public var components: [String: [Keycloak.ComponentExportRepresentation]]?
        @Named("internationalizationEnabled")
        public var internationalizationEnabled: Bool?
        @Named("supportedLocales")
        public var supportedLocales: [String]?
        @Named("defaultLocale")
        public var defaultLocale: String?
        @Named("authenticationFlows")
        public var authenticationFlows: [Keycloak.AuthenticationFlowRepresentation]?
        @Named("authenticatorConfig")
        public var authenticatorConfig: [Keycloak.AuthenticatorConfigRepresentation]?
        @Named("requiredActions")
        public var requiredActions: [Keycloak.RequiredActionProviderRepresentation]?
        @Named("browserFlow")
        public var browserFlow: String?
        @Named("registrationFlow")
        public var registrationFlow: String?
        @Named("directGrantFlow")
        public var directGrantFlow: String?
        @Named("resetCredentialsFlow")
        public var resetCredentialsFlow: String?
        @Named("clientAuthenticationFlow")
        public var clientAuthenticationFlow: String?
        @Named("dockerAuthenticationFlow")
        public var dockerAuthenticationFlow: String?
        @Named("firstBrokerLoginFlow")
        public var firstBrokerLoginFlow: String?
        public var attributes: [String: String]?
        @Named("keycloakVersion")
        public var keycloakVersion: String?
        @Named("userManagedAccessAllowed")
        public var userManagedAccessAllowed: Bool?
        @Named("organizationsEnabled")
        public var organizationsEnabled: Bool?
        public var organizations: [Keycloak.OrganizationRepresentation]?
        @Named("verifiableCredentialsEnabled")
        public var verifiableCredentialsEnabled: Bool?
        @Named("adminPermissionsEnabled")
        public var adminPermissionsEnabled: Bool?
        public var social: Bool?
        @Named("updateProfileOnInitialSocialLogin")
        public var updateProfileOnInitialSocialLogin: Bool?
        @Named("socialProviders")
        public var socialProviders: [String: String]?
        @Named("applicationScopeMappings")
        public var applicationScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]?
        public var applications: [Keycloak.ApplicationRepresentation]?
        @Named("oauthClients")
        public var oauthClients: [Keycloak.OAuthClientRepresentation]?
        @Named("clientTemplates")
        public var clientTemplates: [Keycloak.ClientTemplateRepresentation]?
        @Named("scimApiEnabled")
        public var scimApiEnabled: Bool?

        @inline(never)
        public init(
            id: String? = nil,
            realm: String? = nil,
            displayName: String? = nil,
            displayNameHtml: String? = nil,
            notBefore: Int32? = nil,
            defaultSignatureAlgorithm: String? = nil,
            revokeRefreshToken: Bool? = nil,
            refreshTokenMaxReuse: Int32? = nil,
            accessTokenLifespan: Int32? = nil,
            accessTokenLifespanForImplicitFlow: Int32? = nil,
            ssoSessionIdleTimeout: Int32? = nil,
            ssoSessionMaxLifespan: Int32? = nil,
            ssoSessionIdleTimeoutRememberMe: Int32? = nil,
            ssoSessionMaxLifespanRememberMe: Int32? = nil,
            offlineSessionIdleTimeout: Int32? = nil,
            offlineSessionMaxLifespanEnabled: Bool? = nil,
            offlineSessionMaxLifespan: Int32? = nil,
            clientSessionIdleTimeout: Int32? = nil,
            clientSessionMaxLifespan: Int32? = nil,
            clientOfflineSessionIdleTimeout: Int32? = nil,
            clientOfflineSessionMaxLifespan: Int32? = nil,
            accessCodeLifespan: Int32? = nil,
            accessCodeLifespanUserAction: Int32? = nil,
            accessCodeLifespanLogin: Int32? = nil,
            actionTokenGeneratedByAdminLifespan: Int32? = nil,
            actionTokenGeneratedByUserLifespan: Int32? = nil,
            oauth2DeviceCodeLifespan: Int32? = nil,
            oauth2DevicePollingInterval: Int32? = nil,
            enabled: Bool? = nil,
            sslRequired: String? = nil,
            passwordCredentialGrantAllowed: Bool? = nil,
            registrationAllowed: Bool? = nil,
            registrationEmailAsUsername: Bool? = nil,
            rememberMe: Bool? = nil,
            verifyEmail: Bool? = nil,
            loginWithEmailAllowed: Bool? = nil,
            duplicateEmailsAllowed: Bool? = nil,
            resetPasswordAllowed: Bool? = nil,
            editUsernameAllowed: Bool? = nil,
            userCacheEnabled: Bool? = nil,
            realmCacheEnabled: Bool? = nil,
            bruteForceProtected: Bool? = nil,
            permanentLockout: Bool? = nil,
            maxTemporaryLockouts: Int32? = nil,
            bruteForceStrategy: KeycloakContracts.API.Realms.Request.Create.BruteForceStrategy? = nil,
            maxFailureWaitSeconds: Int32? = nil,
            minimumQuickLoginWaitSeconds: Int32? = nil,
            waitIncrementSeconds: Int32? = nil,
            quickLoginCheckMilliSeconds: Int64? = nil,
            maxDeltaTimeSeconds: Int32? = nil,
            failureFactor: Int32? = nil,
            maxSecondaryAuthFailures: Int32? = nil,
            privateKey: String? = nil,
            publicKey: String? = nil,
            certificate: String? = nil,
            codeSecret: String? = nil,
            roles: Keycloak.RolesRepresentation? = nil,
            groups: [Keycloak.GroupRepresentation]? = nil,
            defaultRoles: [String]? = nil,
            defaultRole: Keycloak.RoleRepresentation? = nil,
            adminPermissionsClient: Keycloak.ClientRepresentation? = nil,
            defaultGroups: [String]? = nil,
            requiredCredentials: [String]? = nil,
            passwordPolicy: String? = nil,
            otpPolicyType: String? = nil,
            otpPolicyAlgorithm: String? = nil,
            otpPolicyInitialCounter: Int32? = nil,
            otpPolicyDigits: Int32? = nil,
            otpPolicyLookAheadWindow: Int32? = nil,
            otpPolicyPeriod: Int32? = nil,
            otpPolicyCodeReusable: Bool? = nil,
            otpSupportedApplications: [String]? = nil,
            localizationTexts: [String: [String: String]]? = nil,
            webAuthnPolicyRpEntityName: String? = nil,
            webAuthnPolicySignatureAlgorithms: [String]? = nil,
            webAuthnPolicyRpId: String? = nil,
            webAuthnPolicyAttestationConveyancePreference: String? = nil,
            webAuthnPolicyAuthenticatorAttachment: String? = nil,
            webAuthnPolicyRequireResidentKey: String? = nil,
            webAuthnPolicyResidentKey: String? = nil,
            webAuthnPolicyUserVerificationRequirement: String? = nil,
            webAuthnPolicyCreateTimeout: Int32? = nil,
            webAuthnPolicyAvoidSameAuthenticatorRegister: Bool? = nil,
            webAuthnPolicyAcceptableAaguids: [String]? = nil,
            webAuthnPolicyExtraOrigins: [String]? = nil,
            webAuthnPolicyPasswordlessRpEntityName: String? = nil,
            webAuthnPolicyPasswordlessSignatureAlgorithms: [String]? = nil,
            webAuthnPolicyPasswordlessRpId: String? = nil,
            webAuthnPolicyPasswordlessAttestationConveyancePreference: String? = nil,
            webAuthnPolicyPasswordlessAuthenticatorAttachment: String? = nil,
            webAuthnPolicyPasswordlessRequireResidentKey: String? = nil,
            webAuthnPolicyPasswordlessResidentKey: String? = nil,
            webAuthnPolicyPasswordlessUserVerificationRequirement: String? = nil,
            webAuthnPolicyPasswordlessCreateTimeout: Int32? = nil,
            webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister: Bool? = nil,
            webAuthnPolicyPasswordlessAcceptableAaguids: [String]? = nil,
            webAuthnPolicyPasswordlessExtraOrigins: [String]? = nil,
            webAuthnPolicyPasswordlessPasskeysEnabled: Bool? = nil,
            webAuthnPolicyPasswordlessMediation: String? = nil,
            clientProfiles: Keycloak.ClientProfilesRepresentation? = nil,
            clientPolicies: Keycloak.ClientPoliciesRepresentation? = nil,
            users: [Keycloak.UserRepresentation]? = nil,
            federatedUsers: [Keycloak.UserRepresentation]? = nil,
            scopeMappings: [Keycloak.ScopeMappingRepresentation]? = nil,
            clientScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]? = nil,
            clients: [Keycloak.ClientRepresentation]? = nil,
            clientScopes: [Keycloak.ClientScopeRepresentation]? = nil,
            defaultDefaultClientScopes: [String]? = nil,
            defaultOptionalClientScopes: [String]? = nil,
            browserSecurityHeaders: [String: String]? = nil,
            smtpServer: [String: String]? = nil,
            userFederationProviders: [Keycloak.UserFederationProviderRepresentation]? = nil,
            userFederationMappers: [Keycloak.UserFederationMapperRepresentation]? = nil,
            loginTheme: String? = nil,
            accountTheme: String? = nil,
            adminTheme: String? = nil,
            emailTheme: String? = nil,
            eventsEnabled: Bool? = nil,
            eventsExpiration: Int64? = nil,
            eventsListeners: [String]? = nil,
            enabledEventTypes: [String]? = nil,
            adminEventsEnabled: Bool? = nil,
            adminEventsDetailsEnabled: Bool? = nil,
            identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
            identityProviderMappers: [Keycloak.IdentityProviderMapperRepresentation]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil,
            components: [String: [Keycloak.ComponentExportRepresentation]]? = nil,
            internationalizationEnabled: Bool? = nil,
            supportedLocales: [String]? = nil,
            defaultLocale: String? = nil,
            authenticationFlows: [Keycloak.AuthenticationFlowRepresentation]? = nil,
            authenticatorConfig: [Keycloak.AuthenticatorConfigRepresentation]? = nil,
            requiredActions: [Keycloak.RequiredActionProviderRepresentation]? = nil,
            browserFlow: String? = nil,
            registrationFlow: String? = nil,
            directGrantFlow: String? = nil,
            resetCredentialsFlow: String? = nil,
            clientAuthenticationFlow: String? = nil,
            dockerAuthenticationFlow: String? = nil,
            firstBrokerLoginFlow: String? = nil,
            attributes: [String: String]? = nil,
            keycloakVersion: String? = nil,
            userManagedAccessAllowed: Bool? = nil,
            organizationsEnabled: Bool? = nil,
            organizations: [Keycloak.OrganizationRepresentation]? = nil,
            verifiableCredentialsEnabled: Bool? = nil,
            adminPermissionsEnabled: Bool? = nil,
            social: Bool? = nil,
            updateProfileOnInitialSocialLogin: Bool? = nil,
            socialProviders: [String: String]? = nil,
            applicationScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]? = nil,
            applications: [Keycloak.ApplicationRepresentation]? = nil,
            oauthClients: [Keycloak.OAuthClientRepresentation]? = nil,
            clientTemplates: [Keycloak.ClientTemplateRepresentation]? = nil,
            scimApiEnabled: Bool? = nil
        ) {
            self.id = id
            self.realm = realm
            self.displayName = displayName
            self.displayNameHtml = displayNameHtml
            self.notBefore = notBefore
            self.defaultSignatureAlgorithm = defaultSignatureAlgorithm
            self.revokeRefreshToken = revokeRefreshToken
            self.refreshTokenMaxReuse = refreshTokenMaxReuse
            self.accessTokenLifespan = accessTokenLifespan
            self.accessTokenLifespanForImplicitFlow = accessTokenLifespanForImplicitFlow
            self.ssoSessionIdleTimeout = ssoSessionIdleTimeout
            self.ssoSessionMaxLifespan = ssoSessionMaxLifespan
            self.ssoSessionIdleTimeoutRememberMe = ssoSessionIdleTimeoutRememberMe
            self.ssoSessionMaxLifespanRememberMe = ssoSessionMaxLifespanRememberMe
            self.offlineSessionIdleTimeout = offlineSessionIdleTimeout
            self.offlineSessionMaxLifespanEnabled = offlineSessionMaxLifespanEnabled
            self.offlineSessionMaxLifespan = offlineSessionMaxLifespan
            self.clientSessionIdleTimeout = clientSessionIdleTimeout
            self.clientSessionMaxLifespan = clientSessionMaxLifespan
            self.clientOfflineSessionIdleTimeout = clientOfflineSessionIdleTimeout
            self.clientOfflineSessionMaxLifespan = clientOfflineSessionMaxLifespan
            self.accessCodeLifespan = accessCodeLifespan
            self.accessCodeLifespanUserAction = accessCodeLifespanUserAction
            self.accessCodeLifespanLogin = accessCodeLifespanLogin
            self.actionTokenGeneratedByAdminLifespan = actionTokenGeneratedByAdminLifespan
            self.actionTokenGeneratedByUserLifespan = actionTokenGeneratedByUserLifespan
            self.oauth2DeviceCodeLifespan = oauth2DeviceCodeLifespan
            self.oauth2DevicePollingInterval = oauth2DevicePollingInterval
            self.enabled = enabled
            self.sslRequired = sslRequired
            self.passwordCredentialGrantAllowed = passwordCredentialGrantAllowed
            self.registrationAllowed = registrationAllowed
            self.registrationEmailAsUsername = registrationEmailAsUsername
            self.rememberMe = rememberMe
            self.verifyEmail = verifyEmail
            self.loginWithEmailAllowed = loginWithEmailAllowed
            self.duplicateEmailsAllowed = duplicateEmailsAllowed
            self.resetPasswordAllowed = resetPasswordAllowed
            self.editUsernameAllowed = editUsernameAllowed
            self.userCacheEnabled = userCacheEnabled
            self.realmCacheEnabled = realmCacheEnabled
            self.bruteForceProtected = bruteForceProtected
            self.permanentLockout = permanentLockout
            self.maxTemporaryLockouts = maxTemporaryLockouts
            self.bruteForceStrategy = bruteForceStrategy
            self.maxFailureWaitSeconds = maxFailureWaitSeconds
            self.minimumQuickLoginWaitSeconds = minimumQuickLoginWaitSeconds
            self.waitIncrementSeconds = waitIncrementSeconds
            self.quickLoginCheckMilliSeconds = quickLoginCheckMilliSeconds
            self.maxDeltaTimeSeconds = maxDeltaTimeSeconds
            self.failureFactor = failureFactor
            self.maxSecondaryAuthFailures = maxSecondaryAuthFailures
            self.privateKey = privateKey
            self.publicKey = publicKey
            self.certificate = certificate
            self.codeSecret = codeSecret
            self.roles = roles
            self.groups = groups
            self.defaultRoles = defaultRoles
            self.defaultRole = defaultRole
            self.adminPermissionsClient = adminPermissionsClient
            self.defaultGroups = defaultGroups
            self.requiredCredentials = requiredCredentials
            self.passwordPolicy = passwordPolicy
            self.otpPolicyType = otpPolicyType
            self.otpPolicyAlgorithm = otpPolicyAlgorithm
            self.otpPolicyInitialCounter = otpPolicyInitialCounter
            self.otpPolicyDigits = otpPolicyDigits
            self.otpPolicyLookAheadWindow = otpPolicyLookAheadWindow
            self.otpPolicyPeriod = otpPolicyPeriod
            self.otpPolicyCodeReusable = otpPolicyCodeReusable
            self.otpSupportedApplications = otpSupportedApplications
            self.localizationTexts = localizationTexts
            self.webAuthnPolicyRpEntityName = webAuthnPolicyRpEntityName
            self.webAuthnPolicySignatureAlgorithms = webAuthnPolicySignatureAlgorithms
            self.webAuthnPolicyRpId = webAuthnPolicyRpId
            self.webAuthnPolicyAttestationConveyancePreference = webAuthnPolicyAttestationConveyancePreference
            self.webAuthnPolicyAuthenticatorAttachment = webAuthnPolicyAuthenticatorAttachment
            self.webAuthnPolicyRequireResidentKey = webAuthnPolicyRequireResidentKey
            self.webAuthnPolicyResidentKey = webAuthnPolicyResidentKey
            self.webAuthnPolicyUserVerificationRequirement = webAuthnPolicyUserVerificationRequirement
            self.webAuthnPolicyCreateTimeout = webAuthnPolicyCreateTimeout
            self.webAuthnPolicyAvoidSameAuthenticatorRegister = webAuthnPolicyAvoidSameAuthenticatorRegister
            self.webAuthnPolicyAcceptableAaguids = webAuthnPolicyAcceptableAaguids
            self.webAuthnPolicyExtraOrigins = webAuthnPolicyExtraOrigins
            self.webAuthnPolicyPasswordlessRpEntityName = webAuthnPolicyPasswordlessRpEntityName
            self.webAuthnPolicyPasswordlessSignatureAlgorithms = webAuthnPolicyPasswordlessSignatureAlgorithms
            self.webAuthnPolicyPasswordlessRpId = webAuthnPolicyPasswordlessRpId
            self.webAuthnPolicyPasswordlessAttestationConveyancePreference = webAuthnPolicyPasswordlessAttestationConveyancePreference
            self.webAuthnPolicyPasswordlessAuthenticatorAttachment = webAuthnPolicyPasswordlessAuthenticatorAttachment
            self.webAuthnPolicyPasswordlessRequireResidentKey = webAuthnPolicyPasswordlessRequireResidentKey
            self.webAuthnPolicyPasswordlessResidentKey = webAuthnPolicyPasswordlessResidentKey
            self.webAuthnPolicyPasswordlessUserVerificationRequirement = webAuthnPolicyPasswordlessUserVerificationRequirement
            self.webAuthnPolicyPasswordlessCreateTimeout = webAuthnPolicyPasswordlessCreateTimeout
            self.webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister = webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister
            self.webAuthnPolicyPasswordlessAcceptableAaguids = webAuthnPolicyPasswordlessAcceptableAaguids
            self.webAuthnPolicyPasswordlessExtraOrigins = webAuthnPolicyPasswordlessExtraOrigins
            self.webAuthnPolicyPasswordlessPasskeysEnabled = webAuthnPolicyPasswordlessPasskeysEnabled
            self.webAuthnPolicyPasswordlessMediation = webAuthnPolicyPasswordlessMediation
            self.clientProfiles = clientProfiles
            self.clientPolicies = clientPolicies
            self.users = users
            self.federatedUsers = federatedUsers
            self.scopeMappings = scopeMappings
            self.clientScopeMappings = clientScopeMappings
            self.clients = clients
            self.clientScopes = clientScopes
            self.defaultDefaultClientScopes = defaultDefaultClientScopes
            self.defaultOptionalClientScopes = defaultOptionalClientScopes
            self.browserSecurityHeaders = browserSecurityHeaders
            self.smtpServer = smtpServer
            self.userFederationProviders = userFederationProviders
            self.userFederationMappers = userFederationMappers
            self.loginTheme = loginTheme
            self.accountTheme = accountTheme
            self.adminTheme = adminTheme
            self.emailTheme = emailTheme
            self.eventsEnabled = eventsEnabled
            self.eventsExpiration = eventsExpiration
            self.eventsListeners = eventsListeners
            self.enabledEventTypes = enabledEventTypes
            self.adminEventsEnabled = adminEventsEnabled
            self.adminEventsDetailsEnabled = adminEventsDetailsEnabled
            self.identityProviders = identityProviders
            self.identityProviderMappers = identityProviderMappers
            self.protocolMappers = protocolMappers
            self.components = components
            self.internationalizationEnabled = internationalizationEnabled
            self.supportedLocales = supportedLocales
            self.defaultLocale = defaultLocale
            self.authenticationFlows = authenticationFlows
            self.authenticatorConfig = authenticatorConfig
            self.requiredActions = requiredActions
            self.browserFlow = browserFlow
            self.registrationFlow = registrationFlow
            self.directGrantFlow = directGrantFlow
            self.resetCredentialsFlow = resetCredentialsFlow
            self.clientAuthenticationFlow = clientAuthenticationFlow
            self.dockerAuthenticationFlow = dockerAuthenticationFlow
            self.firstBrokerLoginFlow = firstBrokerLoginFlow
            self.attributes = attributes
            self.keycloakVersion = keycloakVersion
            self.userManagedAccessAllowed = userManagedAccessAllowed
            self.organizationsEnabled = organizationsEnabled
            self.organizations = organizations
            self.verifiableCredentialsEnabled = verifiableCredentialsEnabled
            self.adminPermissionsEnabled = adminPermissionsEnabled
            self.social = social
            self.updateProfileOnInitialSocialLogin = updateProfileOnInitialSocialLogin
            self.socialProviders = socialProviders
            self.applicationScopeMappings = applicationScopeMappings
            self.applications = applications
            self.oauthClients = oauthClients
            self.clientTemplates = clientTemplates
            self.scimApiEnabled = scimApiEnabled
        }
    }
}

extension KeycloakContracts.API.Realms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var realm: String?
        @Named("displayName")
        public var displayName: String?
        @Named("displayNameHtml")
        public var displayNameHtml: String?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("defaultSignatureAlgorithm")
        public var defaultSignatureAlgorithm: String?
        @Named("revokeRefreshToken")
        public var revokeRefreshToken: Bool?
        @Named("refreshTokenMaxReuse")
        public var refreshTokenMaxReuse: Int32?
        @Named("accessTokenLifespan")
        public var accessTokenLifespan: Int32?
        @Named("accessTokenLifespanForImplicitFlow")
        public var accessTokenLifespanForImplicitFlow: Int32?
        @Named("ssoSessionIdleTimeout")
        public var ssoSessionIdleTimeout: Int32?
        @Named("ssoSessionMaxLifespan")
        public var ssoSessionMaxLifespan: Int32?
        @Named("ssoSessionIdleTimeoutRememberMe")
        public var ssoSessionIdleTimeoutRememberMe: Int32?
        @Named("ssoSessionMaxLifespanRememberMe")
        public var ssoSessionMaxLifespanRememberMe: Int32?
        @Named("offlineSessionIdleTimeout")
        public var offlineSessionIdleTimeout: Int32?
        @Named("offlineSessionMaxLifespanEnabled")
        public var offlineSessionMaxLifespanEnabled: Bool?
        @Named("offlineSessionMaxLifespan")
        public var offlineSessionMaxLifespan: Int32?
        @Named("clientSessionIdleTimeout")
        public var clientSessionIdleTimeout: Int32?
        @Named("clientSessionMaxLifespan")
        public var clientSessionMaxLifespan: Int32?
        @Named("clientOfflineSessionIdleTimeout")
        public var clientOfflineSessionIdleTimeout: Int32?
        @Named("clientOfflineSessionMaxLifespan")
        public var clientOfflineSessionMaxLifespan: Int32?
        @Named("accessCodeLifespan")
        public var accessCodeLifespan: Int32?
        @Named("accessCodeLifespanUserAction")
        public var accessCodeLifespanUserAction: Int32?
        @Named("accessCodeLifespanLogin")
        public var accessCodeLifespanLogin: Int32?
        @Named("actionTokenGeneratedByAdminLifespan")
        public var actionTokenGeneratedByAdminLifespan: Int32?
        @Named("actionTokenGeneratedByUserLifespan")
        public var actionTokenGeneratedByUserLifespan: Int32?
        @Named("oauth2DeviceCodeLifespan")
        public var oauth2DeviceCodeLifespan: Int32?
        @Named("oauth2DevicePollingInterval")
        public var oauth2DevicePollingInterval: Int32?
        public var enabled: Bool?
        @Named("sslRequired")
        public var sslRequired: String?
        @Named("passwordCredentialGrantAllowed")
        public var passwordCredentialGrantAllowed: Bool?
        @Named("registrationAllowed")
        public var registrationAllowed: Bool?
        @Named("registrationEmailAsUsername")
        public var registrationEmailAsUsername: Bool?
        @Named("rememberMe")
        public var rememberMe: Bool?
        @Named("verifyEmail")
        public var verifyEmail: Bool?
        @Named("loginWithEmailAllowed")
        public var loginWithEmailAllowed: Bool?
        @Named("duplicateEmailsAllowed")
        public var duplicateEmailsAllowed: Bool?
        @Named("resetPasswordAllowed")
        public var resetPasswordAllowed: Bool?
        @Named("editUsernameAllowed")
        public var editUsernameAllowed: Bool?
        @Named("userCacheEnabled")
        public var userCacheEnabled: Bool?
        @Named("realmCacheEnabled")
        public var realmCacheEnabled: Bool?
        @Named("bruteForceProtected")
        public var bruteForceProtected: Bool?
        @Named("permanentLockout")
        public var permanentLockout: Bool?
        @Named("maxTemporaryLockouts")
        public var maxTemporaryLockouts: Int32?
        @Named("bruteForceStrategy")
        public var bruteForceStrategy: KeycloakContracts.API.Realms.Request.Replace.BruteForceStrategy?
        @Named("maxFailureWaitSeconds")
        public var maxFailureWaitSeconds: Int32?
        @Named("minimumQuickLoginWaitSeconds")
        public var minimumQuickLoginWaitSeconds: Int32?
        @Named("waitIncrementSeconds")
        public var waitIncrementSeconds: Int32?
        @Named("quickLoginCheckMilliSeconds")
        public var quickLoginCheckMilliSeconds: Int64?
        @Named("maxDeltaTimeSeconds")
        public var maxDeltaTimeSeconds: Int32?
        @Named("failureFactor")
        public var failureFactor: Int32?
        @Named("maxSecondaryAuthFailures")
        public var maxSecondaryAuthFailures: Int32?
        @Named("privateKey")
        public var privateKey: String?
        @Named("publicKey")
        public var publicKey: String?
        public var certificate: String?
        @Named("codeSecret")
        public var codeSecret: String?
        public var roles: Keycloak.RolesRepresentation?
        public var groups: [Keycloak.GroupRepresentation]?
        @Named("defaultRoles")
        public var defaultRoles: [String]?
        @Named("defaultRole")
        public var defaultRole: Keycloak.RoleRepresentation?
        @Named("adminPermissionsClient")
        public var adminPermissionsClient: Keycloak.ClientRepresentation?
        @Named("defaultGroups")
        public var defaultGroups: [String]?
        @Named("requiredCredentials")
        public var requiredCredentials: [String]?
        @Named("passwordPolicy")
        public var passwordPolicy: String?
        @Named("otpPolicyType")
        public var otpPolicyType: String?
        @Named("otpPolicyAlgorithm")
        public var otpPolicyAlgorithm: String?
        @Named("otpPolicyInitialCounter")
        public var otpPolicyInitialCounter: Int32?
        @Named("otpPolicyDigits")
        public var otpPolicyDigits: Int32?
        @Named("otpPolicyLookAheadWindow")
        public var otpPolicyLookAheadWindow: Int32?
        @Named("otpPolicyPeriod")
        public var otpPolicyPeriod: Int32?
        @Named("otpPolicyCodeReusable")
        public var otpPolicyCodeReusable: Bool?
        @Named("otpSupportedApplications")
        public var otpSupportedApplications: [String]?
        @Named("localizationTexts")
        public var localizationTexts: [String: [String: String]]?
        @Named("webAuthnPolicyRpEntityName")
        public var webAuthnPolicyRpEntityName: String?
        @Named("webAuthnPolicySignatureAlgorithms")
        public var webAuthnPolicySignatureAlgorithms: [String]?
        @Named("webAuthnPolicyRpId")
        public var webAuthnPolicyRpId: String?
        @Named("webAuthnPolicyAttestationConveyancePreference")
        public var webAuthnPolicyAttestationConveyancePreference: String?
        @Named("webAuthnPolicyAuthenticatorAttachment")
        public var webAuthnPolicyAuthenticatorAttachment: String?
        @Named("webAuthnPolicyRequireResidentKey")
        public var webAuthnPolicyRequireResidentKey: String?
        @Named("webAuthnPolicyResidentKey")
        public var webAuthnPolicyResidentKey: String?
        @Named("webAuthnPolicyUserVerificationRequirement")
        public var webAuthnPolicyUserVerificationRequirement: String?
        @Named("webAuthnPolicyCreateTimeout")
        public var webAuthnPolicyCreateTimeout: Int32?
        @Named("webAuthnPolicyAvoidSameAuthenticatorRegister")
        public var webAuthnPolicyAvoidSameAuthenticatorRegister: Bool?
        @Named("webAuthnPolicyAcceptableAaguids")
        public var webAuthnPolicyAcceptableAaguids: [String]?
        @Named("webAuthnPolicyExtraOrigins")
        public var webAuthnPolicyExtraOrigins: [String]?
        @Named("webAuthnPolicyPasswordlessRpEntityName")
        public var webAuthnPolicyPasswordlessRpEntityName: String?
        @Named("webAuthnPolicyPasswordlessSignatureAlgorithms")
        public var webAuthnPolicyPasswordlessSignatureAlgorithms: [String]?
        @Named("webAuthnPolicyPasswordlessRpId")
        public var webAuthnPolicyPasswordlessRpId: String?
        @Named("webAuthnPolicyPasswordlessAttestationConveyancePreference")
        public var webAuthnPolicyPasswordlessAttestationConveyancePreference: String?
        @Named("webAuthnPolicyPasswordlessAuthenticatorAttachment")
        public var webAuthnPolicyPasswordlessAuthenticatorAttachment: String?
        @Named("webAuthnPolicyPasswordlessRequireResidentKey")
        public var webAuthnPolicyPasswordlessRequireResidentKey: String?
        @Named("webAuthnPolicyPasswordlessResidentKey")
        public var webAuthnPolicyPasswordlessResidentKey: String?
        @Named("webAuthnPolicyPasswordlessUserVerificationRequirement")
        public var webAuthnPolicyPasswordlessUserVerificationRequirement: String?
        @Named("webAuthnPolicyPasswordlessCreateTimeout")
        public var webAuthnPolicyPasswordlessCreateTimeout: Int32?
        @Named("webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister")
        public var webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister: Bool?
        @Named("webAuthnPolicyPasswordlessAcceptableAaguids")
        public var webAuthnPolicyPasswordlessAcceptableAaguids: [String]?
        @Named("webAuthnPolicyPasswordlessExtraOrigins")
        public var webAuthnPolicyPasswordlessExtraOrigins: [String]?
        @Named("webAuthnPolicyPasswordlessPasskeysEnabled")
        public var webAuthnPolicyPasswordlessPasskeysEnabled: Bool?
        @Named("webAuthnPolicyPasswordlessMediation")
        public var webAuthnPolicyPasswordlessMediation: String?
        @Named("clientProfiles")
        public var clientProfiles: Keycloak.ClientProfilesRepresentation?
        @Named("clientPolicies")
        public var clientPolicies: Keycloak.ClientPoliciesRepresentation?
        public var users: [Keycloak.UserRepresentation]?
        @Named("federatedUsers")
        public var federatedUsers: [Keycloak.UserRepresentation]?
        @Named("scopeMappings")
        public var scopeMappings: [Keycloak.ScopeMappingRepresentation]?
        @Named("clientScopeMappings")
        public var clientScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]?
        public var clients: [Keycloak.ClientRepresentation]?
        @Named("clientScopes")
        public var clientScopes: [Keycloak.ClientScopeRepresentation]?
        @Named("defaultDefaultClientScopes")
        public var defaultDefaultClientScopes: [String]?
        @Named("defaultOptionalClientScopes")
        public var defaultOptionalClientScopes: [String]?
        @Named("browserSecurityHeaders")
        public var browserSecurityHeaders: [String: String]?
        @Named("smtpServer")
        public var smtpServer: [String: String]?
        @Named("userFederationProviders")
        public var userFederationProviders: [Keycloak.UserFederationProviderRepresentation]?
        @Named("userFederationMappers")
        public var userFederationMappers: [Keycloak.UserFederationMapperRepresentation]?
        @Named("loginTheme")
        public var loginTheme: String?
        @Named("accountTheme")
        public var accountTheme: String?
        @Named("adminTheme")
        public var adminTheme: String?
        @Named("emailTheme")
        public var emailTheme: String?
        @Named("eventsEnabled")
        public var eventsEnabled: Bool?
        @Named("eventsExpiration")
        public var eventsExpiration: Int64?
        @Named("eventsListeners")
        public var eventsListeners: [String]?
        @Named("enabledEventTypes")
        public var enabledEventTypes: [String]?
        @Named("adminEventsEnabled")
        public var adminEventsEnabled: Bool?
        @Named("adminEventsDetailsEnabled")
        public var adminEventsDetailsEnabled: Bool?
        @Named("identityProviders")
        public var identityProviders: [Keycloak.IdentityProviderRepresentation]?
        @Named("identityProviderMappers")
        public var identityProviderMappers: [Keycloak.IdentityProviderMapperRepresentation]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?
        public var components: [String: [Keycloak.ComponentExportRepresentation]]?
        @Named("internationalizationEnabled")
        public var internationalizationEnabled: Bool?
        @Named("supportedLocales")
        public var supportedLocales: [String]?
        @Named("defaultLocale")
        public var defaultLocale: String?
        @Named("authenticationFlows")
        public var authenticationFlows: [Keycloak.AuthenticationFlowRepresentation]?
        @Named("authenticatorConfig")
        public var authenticatorConfig: [Keycloak.AuthenticatorConfigRepresentation]?
        @Named("requiredActions")
        public var requiredActions: [Keycloak.RequiredActionProviderRepresentation]?
        @Named("browserFlow")
        public var browserFlow: String?
        @Named("registrationFlow")
        public var registrationFlow: String?
        @Named("directGrantFlow")
        public var directGrantFlow: String?
        @Named("resetCredentialsFlow")
        public var resetCredentialsFlow: String?
        @Named("clientAuthenticationFlow")
        public var clientAuthenticationFlow: String?
        @Named("dockerAuthenticationFlow")
        public var dockerAuthenticationFlow: String?
        @Named("firstBrokerLoginFlow")
        public var firstBrokerLoginFlow: String?
        public var attributes: [String: String]?
        @Named("keycloakVersion")
        public var keycloakVersion: String?
        @Named("userManagedAccessAllowed")
        public var userManagedAccessAllowed: Bool?
        @Named("organizationsEnabled")
        public var organizationsEnabled: Bool?
        public var organizations: [Keycloak.OrganizationRepresentation]?
        @Named("verifiableCredentialsEnabled")
        public var verifiableCredentialsEnabled: Bool?
        @Named("adminPermissionsEnabled")
        public var adminPermissionsEnabled: Bool?
        public var social: Bool?
        @Named("updateProfileOnInitialSocialLogin")
        public var updateProfileOnInitialSocialLogin: Bool?
        @Named("socialProviders")
        public var socialProviders: [String: String]?
        @Named("applicationScopeMappings")
        public var applicationScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]?
        public var applications: [Keycloak.ApplicationRepresentation]?
        @Named("oauthClients")
        public var oauthClients: [Keycloak.OAuthClientRepresentation]?
        @Named("clientTemplates")
        public var clientTemplates: [Keycloak.ClientTemplateRepresentation]?
        @Named("scimApiEnabled")
        public var scimApiEnabled: Bool?

        @inline(never)
        public init(
            id: String? = nil,
            realm: String? = nil,
            displayName: String? = nil,
            displayNameHtml: String? = nil,
            notBefore: Int32? = nil,
            defaultSignatureAlgorithm: String? = nil,
            revokeRefreshToken: Bool? = nil,
            refreshTokenMaxReuse: Int32? = nil,
            accessTokenLifespan: Int32? = nil,
            accessTokenLifespanForImplicitFlow: Int32? = nil,
            ssoSessionIdleTimeout: Int32? = nil,
            ssoSessionMaxLifespan: Int32? = nil,
            ssoSessionIdleTimeoutRememberMe: Int32? = nil,
            ssoSessionMaxLifespanRememberMe: Int32? = nil,
            offlineSessionIdleTimeout: Int32? = nil,
            offlineSessionMaxLifespanEnabled: Bool? = nil,
            offlineSessionMaxLifespan: Int32? = nil,
            clientSessionIdleTimeout: Int32? = nil,
            clientSessionMaxLifespan: Int32? = nil,
            clientOfflineSessionIdleTimeout: Int32? = nil,
            clientOfflineSessionMaxLifespan: Int32? = nil,
            accessCodeLifespan: Int32? = nil,
            accessCodeLifespanUserAction: Int32? = nil,
            accessCodeLifespanLogin: Int32? = nil,
            actionTokenGeneratedByAdminLifespan: Int32? = nil,
            actionTokenGeneratedByUserLifespan: Int32? = nil,
            oauth2DeviceCodeLifespan: Int32? = nil,
            oauth2DevicePollingInterval: Int32? = nil,
            enabled: Bool? = nil,
            sslRequired: String? = nil,
            passwordCredentialGrantAllowed: Bool? = nil,
            registrationAllowed: Bool? = nil,
            registrationEmailAsUsername: Bool? = nil,
            rememberMe: Bool? = nil,
            verifyEmail: Bool? = nil,
            loginWithEmailAllowed: Bool? = nil,
            duplicateEmailsAllowed: Bool? = nil,
            resetPasswordAllowed: Bool? = nil,
            editUsernameAllowed: Bool? = nil,
            userCacheEnabled: Bool? = nil,
            realmCacheEnabled: Bool? = nil,
            bruteForceProtected: Bool? = nil,
            permanentLockout: Bool? = nil,
            maxTemporaryLockouts: Int32? = nil,
            bruteForceStrategy: KeycloakContracts.API.Realms.Request.Replace.BruteForceStrategy? = nil,
            maxFailureWaitSeconds: Int32? = nil,
            minimumQuickLoginWaitSeconds: Int32? = nil,
            waitIncrementSeconds: Int32? = nil,
            quickLoginCheckMilliSeconds: Int64? = nil,
            maxDeltaTimeSeconds: Int32? = nil,
            failureFactor: Int32? = nil,
            maxSecondaryAuthFailures: Int32? = nil,
            privateKey: String? = nil,
            publicKey: String? = nil,
            certificate: String? = nil,
            codeSecret: String? = nil,
            roles: Keycloak.RolesRepresentation? = nil,
            groups: [Keycloak.GroupRepresentation]? = nil,
            defaultRoles: [String]? = nil,
            defaultRole: Keycloak.RoleRepresentation? = nil,
            adminPermissionsClient: Keycloak.ClientRepresentation? = nil,
            defaultGroups: [String]? = nil,
            requiredCredentials: [String]? = nil,
            passwordPolicy: String? = nil,
            otpPolicyType: String? = nil,
            otpPolicyAlgorithm: String? = nil,
            otpPolicyInitialCounter: Int32? = nil,
            otpPolicyDigits: Int32? = nil,
            otpPolicyLookAheadWindow: Int32? = nil,
            otpPolicyPeriod: Int32? = nil,
            otpPolicyCodeReusable: Bool? = nil,
            otpSupportedApplications: [String]? = nil,
            localizationTexts: [String: [String: String]]? = nil,
            webAuthnPolicyRpEntityName: String? = nil,
            webAuthnPolicySignatureAlgorithms: [String]? = nil,
            webAuthnPolicyRpId: String? = nil,
            webAuthnPolicyAttestationConveyancePreference: String? = nil,
            webAuthnPolicyAuthenticatorAttachment: String? = nil,
            webAuthnPolicyRequireResidentKey: String? = nil,
            webAuthnPolicyResidentKey: String? = nil,
            webAuthnPolicyUserVerificationRequirement: String? = nil,
            webAuthnPolicyCreateTimeout: Int32? = nil,
            webAuthnPolicyAvoidSameAuthenticatorRegister: Bool? = nil,
            webAuthnPolicyAcceptableAaguids: [String]? = nil,
            webAuthnPolicyExtraOrigins: [String]? = nil,
            webAuthnPolicyPasswordlessRpEntityName: String? = nil,
            webAuthnPolicyPasswordlessSignatureAlgorithms: [String]? = nil,
            webAuthnPolicyPasswordlessRpId: String? = nil,
            webAuthnPolicyPasswordlessAttestationConveyancePreference: String? = nil,
            webAuthnPolicyPasswordlessAuthenticatorAttachment: String? = nil,
            webAuthnPolicyPasswordlessRequireResidentKey: String? = nil,
            webAuthnPolicyPasswordlessResidentKey: String? = nil,
            webAuthnPolicyPasswordlessUserVerificationRequirement: String? = nil,
            webAuthnPolicyPasswordlessCreateTimeout: Int32? = nil,
            webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister: Bool? = nil,
            webAuthnPolicyPasswordlessAcceptableAaguids: [String]? = nil,
            webAuthnPolicyPasswordlessExtraOrigins: [String]? = nil,
            webAuthnPolicyPasswordlessPasskeysEnabled: Bool? = nil,
            webAuthnPolicyPasswordlessMediation: String? = nil,
            clientProfiles: Keycloak.ClientProfilesRepresentation? = nil,
            clientPolicies: Keycloak.ClientPoliciesRepresentation? = nil,
            users: [Keycloak.UserRepresentation]? = nil,
            federatedUsers: [Keycloak.UserRepresentation]? = nil,
            scopeMappings: [Keycloak.ScopeMappingRepresentation]? = nil,
            clientScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]? = nil,
            clients: [Keycloak.ClientRepresentation]? = nil,
            clientScopes: [Keycloak.ClientScopeRepresentation]? = nil,
            defaultDefaultClientScopes: [String]? = nil,
            defaultOptionalClientScopes: [String]? = nil,
            browserSecurityHeaders: [String: String]? = nil,
            smtpServer: [String: String]? = nil,
            userFederationProviders: [Keycloak.UserFederationProviderRepresentation]? = nil,
            userFederationMappers: [Keycloak.UserFederationMapperRepresentation]? = nil,
            loginTheme: String? = nil,
            accountTheme: String? = nil,
            adminTheme: String? = nil,
            emailTheme: String? = nil,
            eventsEnabled: Bool? = nil,
            eventsExpiration: Int64? = nil,
            eventsListeners: [String]? = nil,
            enabledEventTypes: [String]? = nil,
            adminEventsEnabled: Bool? = nil,
            adminEventsDetailsEnabled: Bool? = nil,
            identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
            identityProviderMappers: [Keycloak.IdentityProviderMapperRepresentation]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil,
            components: [String: [Keycloak.ComponentExportRepresentation]]? = nil,
            internationalizationEnabled: Bool? = nil,
            supportedLocales: [String]? = nil,
            defaultLocale: String? = nil,
            authenticationFlows: [Keycloak.AuthenticationFlowRepresentation]? = nil,
            authenticatorConfig: [Keycloak.AuthenticatorConfigRepresentation]? = nil,
            requiredActions: [Keycloak.RequiredActionProviderRepresentation]? = nil,
            browserFlow: String? = nil,
            registrationFlow: String? = nil,
            directGrantFlow: String? = nil,
            resetCredentialsFlow: String? = nil,
            clientAuthenticationFlow: String? = nil,
            dockerAuthenticationFlow: String? = nil,
            firstBrokerLoginFlow: String? = nil,
            attributes: [String: String]? = nil,
            keycloakVersion: String? = nil,
            userManagedAccessAllowed: Bool? = nil,
            organizationsEnabled: Bool? = nil,
            organizations: [Keycloak.OrganizationRepresentation]? = nil,
            verifiableCredentialsEnabled: Bool? = nil,
            adminPermissionsEnabled: Bool? = nil,
            social: Bool? = nil,
            updateProfileOnInitialSocialLogin: Bool? = nil,
            socialProviders: [String: String]? = nil,
            applicationScopeMappings: [String: [Keycloak.ScopeMappingRepresentation]]? = nil,
            applications: [Keycloak.ApplicationRepresentation]? = nil,
            oauthClients: [Keycloak.OAuthClientRepresentation]? = nil,
            clientTemplates: [Keycloak.ClientTemplateRepresentation]? = nil,
            scimApiEnabled: Bool? = nil
        ) {
            self.id = id
            self.realm = realm
            self.displayName = displayName
            self.displayNameHtml = displayNameHtml
            self.notBefore = notBefore
            self.defaultSignatureAlgorithm = defaultSignatureAlgorithm
            self.revokeRefreshToken = revokeRefreshToken
            self.refreshTokenMaxReuse = refreshTokenMaxReuse
            self.accessTokenLifespan = accessTokenLifespan
            self.accessTokenLifespanForImplicitFlow = accessTokenLifespanForImplicitFlow
            self.ssoSessionIdleTimeout = ssoSessionIdleTimeout
            self.ssoSessionMaxLifespan = ssoSessionMaxLifespan
            self.ssoSessionIdleTimeoutRememberMe = ssoSessionIdleTimeoutRememberMe
            self.ssoSessionMaxLifespanRememberMe = ssoSessionMaxLifespanRememberMe
            self.offlineSessionIdleTimeout = offlineSessionIdleTimeout
            self.offlineSessionMaxLifespanEnabled = offlineSessionMaxLifespanEnabled
            self.offlineSessionMaxLifespan = offlineSessionMaxLifespan
            self.clientSessionIdleTimeout = clientSessionIdleTimeout
            self.clientSessionMaxLifespan = clientSessionMaxLifespan
            self.clientOfflineSessionIdleTimeout = clientOfflineSessionIdleTimeout
            self.clientOfflineSessionMaxLifespan = clientOfflineSessionMaxLifespan
            self.accessCodeLifespan = accessCodeLifespan
            self.accessCodeLifespanUserAction = accessCodeLifespanUserAction
            self.accessCodeLifespanLogin = accessCodeLifespanLogin
            self.actionTokenGeneratedByAdminLifespan = actionTokenGeneratedByAdminLifespan
            self.actionTokenGeneratedByUserLifespan = actionTokenGeneratedByUserLifespan
            self.oauth2DeviceCodeLifespan = oauth2DeviceCodeLifespan
            self.oauth2DevicePollingInterval = oauth2DevicePollingInterval
            self.enabled = enabled
            self.sslRequired = sslRequired
            self.passwordCredentialGrantAllowed = passwordCredentialGrantAllowed
            self.registrationAllowed = registrationAllowed
            self.registrationEmailAsUsername = registrationEmailAsUsername
            self.rememberMe = rememberMe
            self.verifyEmail = verifyEmail
            self.loginWithEmailAllowed = loginWithEmailAllowed
            self.duplicateEmailsAllowed = duplicateEmailsAllowed
            self.resetPasswordAllowed = resetPasswordAllowed
            self.editUsernameAllowed = editUsernameAllowed
            self.userCacheEnabled = userCacheEnabled
            self.realmCacheEnabled = realmCacheEnabled
            self.bruteForceProtected = bruteForceProtected
            self.permanentLockout = permanentLockout
            self.maxTemporaryLockouts = maxTemporaryLockouts
            self.bruteForceStrategy = bruteForceStrategy
            self.maxFailureWaitSeconds = maxFailureWaitSeconds
            self.minimumQuickLoginWaitSeconds = minimumQuickLoginWaitSeconds
            self.waitIncrementSeconds = waitIncrementSeconds
            self.quickLoginCheckMilliSeconds = quickLoginCheckMilliSeconds
            self.maxDeltaTimeSeconds = maxDeltaTimeSeconds
            self.failureFactor = failureFactor
            self.maxSecondaryAuthFailures = maxSecondaryAuthFailures
            self.privateKey = privateKey
            self.publicKey = publicKey
            self.certificate = certificate
            self.codeSecret = codeSecret
            self.roles = roles
            self.groups = groups
            self.defaultRoles = defaultRoles
            self.defaultRole = defaultRole
            self.adminPermissionsClient = adminPermissionsClient
            self.defaultGroups = defaultGroups
            self.requiredCredentials = requiredCredentials
            self.passwordPolicy = passwordPolicy
            self.otpPolicyType = otpPolicyType
            self.otpPolicyAlgorithm = otpPolicyAlgorithm
            self.otpPolicyInitialCounter = otpPolicyInitialCounter
            self.otpPolicyDigits = otpPolicyDigits
            self.otpPolicyLookAheadWindow = otpPolicyLookAheadWindow
            self.otpPolicyPeriod = otpPolicyPeriod
            self.otpPolicyCodeReusable = otpPolicyCodeReusable
            self.otpSupportedApplications = otpSupportedApplications
            self.localizationTexts = localizationTexts
            self.webAuthnPolicyRpEntityName = webAuthnPolicyRpEntityName
            self.webAuthnPolicySignatureAlgorithms = webAuthnPolicySignatureAlgorithms
            self.webAuthnPolicyRpId = webAuthnPolicyRpId
            self.webAuthnPolicyAttestationConveyancePreference = webAuthnPolicyAttestationConveyancePreference
            self.webAuthnPolicyAuthenticatorAttachment = webAuthnPolicyAuthenticatorAttachment
            self.webAuthnPolicyRequireResidentKey = webAuthnPolicyRequireResidentKey
            self.webAuthnPolicyResidentKey = webAuthnPolicyResidentKey
            self.webAuthnPolicyUserVerificationRequirement = webAuthnPolicyUserVerificationRequirement
            self.webAuthnPolicyCreateTimeout = webAuthnPolicyCreateTimeout
            self.webAuthnPolicyAvoidSameAuthenticatorRegister = webAuthnPolicyAvoidSameAuthenticatorRegister
            self.webAuthnPolicyAcceptableAaguids = webAuthnPolicyAcceptableAaguids
            self.webAuthnPolicyExtraOrigins = webAuthnPolicyExtraOrigins
            self.webAuthnPolicyPasswordlessRpEntityName = webAuthnPolicyPasswordlessRpEntityName
            self.webAuthnPolicyPasswordlessSignatureAlgorithms = webAuthnPolicyPasswordlessSignatureAlgorithms
            self.webAuthnPolicyPasswordlessRpId = webAuthnPolicyPasswordlessRpId
            self.webAuthnPolicyPasswordlessAttestationConveyancePreference = webAuthnPolicyPasswordlessAttestationConveyancePreference
            self.webAuthnPolicyPasswordlessAuthenticatorAttachment = webAuthnPolicyPasswordlessAuthenticatorAttachment
            self.webAuthnPolicyPasswordlessRequireResidentKey = webAuthnPolicyPasswordlessRequireResidentKey
            self.webAuthnPolicyPasswordlessResidentKey = webAuthnPolicyPasswordlessResidentKey
            self.webAuthnPolicyPasswordlessUserVerificationRequirement = webAuthnPolicyPasswordlessUserVerificationRequirement
            self.webAuthnPolicyPasswordlessCreateTimeout = webAuthnPolicyPasswordlessCreateTimeout
            self.webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister = webAuthnPolicyPasswordlessAvoidSameAuthenticatorRegister
            self.webAuthnPolicyPasswordlessAcceptableAaguids = webAuthnPolicyPasswordlessAcceptableAaguids
            self.webAuthnPolicyPasswordlessExtraOrigins = webAuthnPolicyPasswordlessExtraOrigins
            self.webAuthnPolicyPasswordlessPasskeysEnabled = webAuthnPolicyPasswordlessPasskeysEnabled
            self.webAuthnPolicyPasswordlessMediation = webAuthnPolicyPasswordlessMediation
            self.clientProfiles = clientProfiles
            self.clientPolicies = clientPolicies
            self.users = users
            self.federatedUsers = federatedUsers
            self.scopeMappings = scopeMappings
            self.clientScopeMappings = clientScopeMappings
            self.clients = clients
            self.clientScopes = clientScopes
            self.defaultDefaultClientScopes = defaultDefaultClientScopes
            self.defaultOptionalClientScopes = defaultOptionalClientScopes
            self.browserSecurityHeaders = browserSecurityHeaders
            self.smtpServer = smtpServer
            self.userFederationProviders = userFederationProviders
            self.userFederationMappers = userFederationMappers
            self.loginTheme = loginTheme
            self.accountTheme = accountTheme
            self.adminTheme = adminTheme
            self.emailTheme = emailTheme
            self.eventsEnabled = eventsEnabled
            self.eventsExpiration = eventsExpiration
            self.eventsListeners = eventsListeners
            self.enabledEventTypes = enabledEventTypes
            self.adminEventsEnabled = adminEventsEnabled
            self.adminEventsDetailsEnabled = adminEventsDetailsEnabled
            self.identityProviders = identityProviders
            self.identityProviderMappers = identityProviderMappers
            self.protocolMappers = protocolMappers
            self.components = components
            self.internationalizationEnabled = internationalizationEnabled
            self.supportedLocales = supportedLocales
            self.defaultLocale = defaultLocale
            self.authenticationFlows = authenticationFlows
            self.authenticatorConfig = authenticatorConfig
            self.requiredActions = requiredActions
            self.browserFlow = browserFlow
            self.registrationFlow = registrationFlow
            self.directGrantFlow = directGrantFlow
            self.resetCredentialsFlow = resetCredentialsFlow
            self.clientAuthenticationFlow = clientAuthenticationFlow
            self.dockerAuthenticationFlow = dockerAuthenticationFlow
            self.firstBrokerLoginFlow = firstBrokerLoginFlow
            self.attributes = attributes
            self.keycloakVersion = keycloakVersion
            self.userManagedAccessAllowed = userManagedAccessAllowed
            self.organizationsEnabled = organizationsEnabled
            self.organizations = organizations
            self.verifiableCredentialsEnabled = verifiableCredentialsEnabled
            self.adminPermissionsEnabled = adminPermissionsEnabled
            self.social = social
            self.updateProfileOnInitialSocialLogin = updateProfileOnInitialSocialLogin
            self.socialProviders = socialProviders
            self.applicationScopeMappings = applicationScopeMappings
            self.applications = applications
            self.oauthClients = oauthClients
            self.clientTemplates = clientTemplates
            self.scimApiEnabled = scimApiEnabled
        }
    }
}

extension KeycloakContracts.API.Realms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PartialExportQuery: Hashable, Sendable, Form.Coded {
        @Named("exportClients")
        public var exportClients: Bool?
        @Named("exportGroupsAndRoles")
        public var exportGroupsAndRoles: Bool?

        public init(exportClients: Bool? = nil, exportGroupsAndRoles: Bool? = nil) {
            self.exportClients = exportClients
            self.exportGroupsAndRoles = exportGroupsAndRoles
        }
    }
}

extension KeycloakContracts.API.Realms.Request.Create.BruteForceStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINEAR": .linear
            case "MULTIPLE": .multiple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linear: "LINEAR"
        case .multiple: "MULTIPLE"
        case .other(let value): value
        }
    }
}

extension KeycloakContracts.API.Realms.Request.Create {
    public enum BruteForceStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case multiple
        case other(String)
    }
}

extension KeycloakContracts.API.Realms.Request.Replace.BruteForceStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINEAR": .linear
            case "MULTIPLE": .multiple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linear: "LINEAR"
        case .multiple: "MULTIPLE"
        case .other(let value): value
        }
    }
}

extension KeycloakContracts.API.Realms.Request.Replace {
    public enum BruteForceStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case multiple
        case other(String)
    }
}

extension KeycloakContracts.API.Realms {
    public typealias AdminEvents = KeycloakContracts1.Realms.AdminEvents
}

extension KeycloakContracts.API.Realms {
    public typealias AttackDetection = KeycloakContracts1.Realms.AttackDetection
}

extension KeycloakContracts.API.Realms {
    public typealias Authentication = KeycloakContracts1.Realms.Authentication
}

extension KeycloakContracts.API.Realms {
    public typealias ClientPolicies = KeycloakContracts1.Realms.ClientPolicies
}

extension KeycloakContracts.API.Realms {
    public typealias ClientRegistrationPolicy = KeycloakContracts1.Realms.ClientRegistrationPolicy
}

extension KeycloakContracts.API.Realms {
    public typealias ClientScopes = KeycloakContracts1.Realms.ClientScopes
}

extension KeycloakContracts.API.Realms {
    public typealias ClientSessionStats = KeycloakContracts1.Realms.ClientSessionStats
}

extension KeycloakContracts.API.Realms {
    public typealias ClientTemplates = KeycloakContracts1.Realms.ClientTemplates
}

extension KeycloakContracts.API.Realms {
    public typealias ClientTypes = KeycloakContracts1.Realms.ClientTypes
}

extension KeycloakContracts.API.Realms {
    public typealias Clients = KeycloakContracts2.Realms.Clients
}

extension KeycloakContracts.API.Realms {
    public typealias ClientsInitialAccess = KeycloakContracts2.Realms.ClientsInitialAccess
}

extension KeycloakContracts.API.Realms {
    public typealias Components = KeycloakContracts2.Realms.Components
}

extension KeycloakContracts.API.Realms {
    public typealias CredentialRegistrators = KeycloakContracts2.Realms.CredentialRegistrators
}

extension KeycloakContracts.API.Realms {
    public typealias DefaultDefaultClientScopes = KeycloakContracts2.Realms.DefaultDefaultClientScopes
}

extension KeycloakContracts.API.Realms {
    public typealias DefaultGroups = KeycloakContracts2.Realms.DefaultGroups
}

extension KeycloakContracts.API.Realms {
    public typealias DefaultOptionalClientScopes = KeycloakContracts2.Realms.DefaultOptionalClientScopes
}

extension KeycloakContracts.API.Realms {
    public typealias Events = KeycloakContracts2.Realms.Events
}

extension KeycloakContracts.API.Realms {
    public typealias GroupByPath = KeycloakContracts2.Realms.GroupByPath
}

extension KeycloakContracts.API.Realms {
    public typealias Groups = KeycloakContracts3.Realms.Groups
}

extension KeycloakContracts.API.Realms {
    public typealias IdentityProvider = KeycloakContracts3.Realms.IdentityProvider
}

extension KeycloakContracts.API.Realms {
    public typealias Keys = KeycloakContracts3.Realms.Keys
}

extension KeycloakContracts.API.Realms {
    public typealias Localization = KeycloakContracts3.Realms.Localization
}

extension KeycloakContracts.API.Realms {
    public typealias Organizations = KeycloakContracts3.Realms.Organizations
}

extension KeycloakContracts.API.Realms {
    public typealias Roles = KeycloakContracts3.Realms.Roles
}

extension KeycloakContracts.API.Realms {
    public typealias RolesById = KeycloakContracts3.Realms.RolesById
}

extension KeycloakContracts.API.Realms {
    public typealias Sessions = KeycloakContracts3.Realms.Sessions
}

extension KeycloakContracts.API.Realms {
    public typealias Users = KeycloakContracts4.Realms.Users
}

extension KeycloakContracts.API.Realms {
    public typealias UsersManagementPermissions = KeycloakContracts4.Realms.UsersManagementPermissions
}

extension KeycloakContracts.API.Realms {
    public typealias Workflows = KeycloakContracts4.Realms.Workflows
}
