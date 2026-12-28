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

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var authz: KeycloakContracts2.Realms.Clients.Authz { get }
            var availableClientScopes: KeycloakContracts2.Realms.Clients.AvailableClientScopes { get }
            var certificates: KeycloakContracts2.Realms.Clients.Certificates { get }
            var clientSecret: KeycloakContracts2.Realms.Clients.ClientSecret { get }
            var defaultClientScopes: KeycloakContracts2.Realms.Clients.DefaultClientScopes { get }
            var evaluateScopes: KeycloakContracts2.Realms.Clients.EvaluateScopes { get }
            var installation: KeycloakContracts2.Realms.Clients.Installation { get }
            var management: KeycloakContracts2.Realms.Clients.Management { get }
            var nodes: KeycloakContracts2.Realms.Clients.Nodes { get }
            var offlineSessionCount: KeycloakContracts2.Realms.Clients.OfflineSessionCount { get }
            var offlineSessions: KeycloakContracts2.Realms.Clients.OfflineSessions { get }
            var optionalClientScopes: KeycloakContracts2.Realms.Clients.OptionalClientScopes { get }
            var protocolMappers: KeycloakContracts2.Realms.Clients.ProtocolMappers { get }
            var roles: KeycloakContracts2.Realms.Clients.Roles { get }
            var scopeMappings: KeycloakContracts2.Realms.Clients.ScopeMappings { get }
            var serviceAccountUser: KeycloakContracts2.Realms.Clients.ServiceAccountUser { get }
            var sessionCount: KeycloakContracts2.Realms.Clients.SessionCount { get }
            var testNodesAvailable: KeycloakContracts2.Realms.Clients.TestNodesAvailable { get }
            var userSessions: KeycloakContracts2.Realms.Clients.UserSessions { get }
            func list(realm: String, _ query: KeycloakContracts2.Realms.Clients.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.ClientRepresentation]
            func create(realm: String, _ request: KeycloakContracts2.Realms.Clients.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.ClientRepresentation
            func replace(realm: String, clientUuid: String, _ request: KeycloakContracts2.Realms.Clients.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String) async throws(Keycloak.Failure)
            func pushRevocation(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.GlobalRequestResult
            func registrationAccessToken(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.ClientRepresentation
        }
    }
}

extension KeycloakContracts2.Realms.Clients: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
    }
}

extension KeycloakContracts2.Realms.Clients.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
    }
}

extension KeycloakContracts2.Realms.Clients.PushRevocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "push-revocation"
    }
}

extension KeycloakContracts2.Realms.Clients.RegistrationAccessToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "registration-access-token"
    }
}

extension KeycloakContracts2.Realms.Clients {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?
        public var first: Int32?
        public var max: Int32?
        public var q: String?
        public var search: Bool?
        @Named("viewableOnly")
        public var viewableOnly: Bool?

        public init(clientId: String? = nil, first: Int32? = nil, max: Int32? = nil, q: String? = nil, search: Bool? = nil, viewableOnly: Bool? = nil) {
            self.clientId = clientId
            self.first = first
            self.max = max
            self.q = q
            self.search = search
            self.viewableOnly = viewableOnly
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
        public var name: String?
        public var description: String?
        public var type: String?
        @Named("rootUrl")
        public var rootUrl: String?
        @Named("adminUrl")
        public var adminUrl: String?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("surrogateAuthRequired")
        public var surrogateAuthRequired: Bool?
        public var enabled: Bool?
        @Named("alwaysDisplayInConsole")
        public var alwaysDisplayInConsole: Bool?
        @Named("clientAuthenticatorType")
        public var clientAuthenticatorType: String?
        public var secret: String?
        @Named("registrationAccessToken")
        public var registrationAccessToken: String?
        @Named("defaultRoles")
        public var defaultRoles: [String]?
        @Named("redirectUris")
        public var redirectUris: [String]?
        @Named("webOrigins")
        public var webOrigins: [String]?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("bearerOnly")
        public var bearerOnly: Bool?
        @Named("consentRequired")
        public var consentRequired: Bool?
        @Named("standardFlowEnabled")
        public var standardFlowEnabled: Bool?
        @Named("implicitFlowEnabled")
        public var implicitFlowEnabled: Bool?
        @Named("directAccessGrantsEnabled")
        public var directAccessGrantsEnabled: Bool?
        @Named("serviceAccountsEnabled")
        public var serviceAccountsEnabled: Bool?
        @Named("authorizationServicesEnabled")
        public var authorizationServicesEnabled: Bool?
        @Named("directGrantsOnly")
        public var directGrantsOnly: Bool?
        @Named("publicClient")
        public var publicClient: Bool?
        @Named("frontchannelLogout")
        public var frontchannelLogout: Bool?
        public var `protocol`: String?
        public var attributes: [String: String]?
        @Named("authenticationFlowBindingOverrides")
        public var authenticationFlowBindingOverrides: [String: String]?
        @Named("fullScopeAllowed")
        public var fullScopeAllowed: Bool?
        @Named("nodeReRegistrationTimeout")
        public var nodeReRegistrationTimeout: Int32?
        @Named("registeredNodes")
        public var registeredNodes: [String: Int32]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?
        @Named("clientTemplate")
        public var clientTemplate: String?
        @Named("useTemplateConfig")
        public var useTemplateConfig: Bool?
        @Named("useTemplateScope")
        public var useTemplateScope: Bool?
        @Named("useTemplateMappers")
        public var useTemplateMappers: Bool?
        @Named("defaultClientScopes")
        public var defaultClientScopes: [String]?
        @Named("optionalClientScopes")
        public var optionalClientScopes: [String]?
        @Named("authorizationSettings")
        public var authorizationSettings: Keycloak.ResourceServerRepresentation?
        public var access: [String: Bool]?
        public var origin: String?

        @inline(never)
        public init(
            id: String? = nil,
            clientId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            type: String? = nil,
            rootUrl: String? = nil,
            adminUrl: String? = nil,
            baseUrl: String? = nil,
            surrogateAuthRequired: Bool? = nil,
            enabled: Bool? = nil,
            alwaysDisplayInConsole: Bool? = nil,
            clientAuthenticatorType: String? = nil,
            secret: String? = nil,
            registrationAccessToken: String? = nil,
            defaultRoles: [String]? = nil,
            redirectUris: [String]? = nil,
            webOrigins: [String]? = nil,
            notBefore: Int32? = nil,
            bearerOnly: Bool? = nil,
            consentRequired: Bool? = nil,
            standardFlowEnabled: Bool? = nil,
            implicitFlowEnabled: Bool? = nil,
            directAccessGrantsEnabled: Bool? = nil,
            serviceAccountsEnabled: Bool? = nil,
            authorizationServicesEnabled: Bool? = nil,
            directGrantsOnly: Bool? = nil,
            publicClient: Bool? = nil,
            frontchannelLogout: Bool? = nil,
            protocol: String? = nil,
            attributes: [String: String]? = nil,
            authenticationFlowBindingOverrides: [String: String]? = nil,
            fullScopeAllowed: Bool? = nil,
            nodeReRegistrationTimeout: Int32? = nil,
            registeredNodes: [String: Int32]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil,
            clientTemplate: String? = nil,
            useTemplateConfig: Bool? = nil,
            useTemplateScope: Bool? = nil,
            useTemplateMappers: Bool? = nil,
            defaultClientScopes: [String]? = nil,
            optionalClientScopes: [String]? = nil,
            authorizationSettings: Keycloak.ResourceServerRepresentation? = nil,
            access: [String: Bool]? = nil,
            origin: String? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.description = description
            self.type = type
            self.rootUrl = rootUrl
            self.adminUrl = adminUrl
            self.baseUrl = baseUrl
            self.surrogateAuthRequired = surrogateAuthRequired
            self.enabled = enabled
            self.alwaysDisplayInConsole = alwaysDisplayInConsole
            self.clientAuthenticatorType = clientAuthenticatorType
            self.secret = secret
            self.registrationAccessToken = registrationAccessToken
            self.defaultRoles = defaultRoles
            self.redirectUris = redirectUris
            self.webOrigins = webOrigins
            self.notBefore = notBefore
            self.bearerOnly = bearerOnly
            self.consentRequired = consentRequired
            self.standardFlowEnabled = standardFlowEnabled
            self.implicitFlowEnabled = implicitFlowEnabled
            self.directAccessGrantsEnabled = directAccessGrantsEnabled
            self.serviceAccountsEnabled = serviceAccountsEnabled
            self.authorizationServicesEnabled = authorizationServicesEnabled
            self.directGrantsOnly = directGrantsOnly
            self.publicClient = publicClient
            self.frontchannelLogout = frontchannelLogout
            self.`protocol` = `protocol`
            self.attributes = attributes
            self.authenticationFlowBindingOverrides = authenticationFlowBindingOverrides
            self.fullScopeAllowed = fullScopeAllowed
            self.nodeReRegistrationTimeout = nodeReRegistrationTimeout
            self.registeredNodes = registeredNodes
            self.protocolMappers = protocolMappers
            self.clientTemplate = clientTemplate
            self.useTemplateConfig = useTemplateConfig
            self.useTemplateScope = useTemplateScope
            self.useTemplateMappers = useTemplateMappers
            self.defaultClientScopes = defaultClientScopes
            self.optionalClientScopes = optionalClientScopes
            self.authorizationSettings = authorizationSettings
            self.access = access
            self.origin = origin
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
        public var name: String?
        public var description: String?
        public var type: String?
        @Named("rootUrl")
        public var rootUrl: String?
        @Named("adminUrl")
        public var adminUrl: String?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("surrogateAuthRequired")
        public var surrogateAuthRequired: Bool?
        public var enabled: Bool?
        @Named("alwaysDisplayInConsole")
        public var alwaysDisplayInConsole: Bool?
        @Named("clientAuthenticatorType")
        public var clientAuthenticatorType: String?
        public var secret: String?
        @Named("registrationAccessToken")
        public var registrationAccessToken: String?
        @Named("defaultRoles")
        public var defaultRoles: [String]?
        @Named("redirectUris")
        public var redirectUris: [String]?
        @Named("webOrigins")
        public var webOrigins: [String]?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("bearerOnly")
        public var bearerOnly: Bool?
        @Named("consentRequired")
        public var consentRequired: Bool?
        @Named("standardFlowEnabled")
        public var standardFlowEnabled: Bool?
        @Named("implicitFlowEnabled")
        public var implicitFlowEnabled: Bool?
        @Named("directAccessGrantsEnabled")
        public var directAccessGrantsEnabled: Bool?
        @Named("serviceAccountsEnabled")
        public var serviceAccountsEnabled: Bool?
        @Named("authorizationServicesEnabled")
        public var authorizationServicesEnabled: Bool?
        @Named("directGrantsOnly")
        public var directGrantsOnly: Bool?
        @Named("publicClient")
        public var publicClient: Bool?
        @Named("frontchannelLogout")
        public var frontchannelLogout: Bool?
        public var `protocol`: String?
        public var attributes: [String: String]?
        @Named("authenticationFlowBindingOverrides")
        public var authenticationFlowBindingOverrides: [String: String]?
        @Named("fullScopeAllowed")
        public var fullScopeAllowed: Bool?
        @Named("nodeReRegistrationTimeout")
        public var nodeReRegistrationTimeout: Int32?
        @Named("registeredNodes")
        public var registeredNodes: [String: Int32]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?
        @Named("clientTemplate")
        public var clientTemplate: String?
        @Named("useTemplateConfig")
        public var useTemplateConfig: Bool?
        @Named("useTemplateScope")
        public var useTemplateScope: Bool?
        @Named("useTemplateMappers")
        public var useTemplateMappers: Bool?
        @Named("defaultClientScopes")
        public var defaultClientScopes: [String]?
        @Named("optionalClientScopes")
        public var optionalClientScopes: [String]?
        @Named("authorizationSettings")
        public var authorizationSettings: Keycloak.ResourceServerRepresentation?
        public var access: [String: Bool]?
        public var origin: String?

        @inline(never)
        public init(
            id: String? = nil,
            clientId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            type: String? = nil,
            rootUrl: String? = nil,
            adminUrl: String? = nil,
            baseUrl: String? = nil,
            surrogateAuthRequired: Bool? = nil,
            enabled: Bool? = nil,
            alwaysDisplayInConsole: Bool? = nil,
            clientAuthenticatorType: String? = nil,
            secret: String? = nil,
            registrationAccessToken: String? = nil,
            defaultRoles: [String]? = nil,
            redirectUris: [String]? = nil,
            webOrigins: [String]? = nil,
            notBefore: Int32? = nil,
            bearerOnly: Bool? = nil,
            consentRequired: Bool? = nil,
            standardFlowEnabled: Bool? = nil,
            implicitFlowEnabled: Bool? = nil,
            directAccessGrantsEnabled: Bool? = nil,
            serviceAccountsEnabled: Bool? = nil,
            authorizationServicesEnabled: Bool? = nil,
            directGrantsOnly: Bool? = nil,
            publicClient: Bool? = nil,
            frontchannelLogout: Bool? = nil,
            protocol: String? = nil,
            attributes: [String: String]? = nil,
            authenticationFlowBindingOverrides: [String: String]? = nil,
            fullScopeAllowed: Bool? = nil,
            nodeReRegistrationTimeout: Int32? = nil,
            registeredNodes: [String: Int32]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil,
            clientTemplate: String? = nil,
            useTemplateConfig: Bool? = nil,
            useTemplateScope: Bool? = nil,
            useTemplateMappers: Bool? = nil,
            defaultClientScopes: [String]? = nil,
            optionalClientScopes: [String]? = nil,
            authorizationSettings: Keycloak.ResourceServerRepresentation? = nil,
            access: [String: Bool]? = nil,
            origin: String? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.description = description
            self.type = type
            self.rootUrl = rootUrl
            self.adminUrl = adminUrl
            self.baseUrl = baseUrl
            self.surrogateAuthRequired = surrogateAuthRequired
            self.enabled = enabled
            self.alwaysDisplayInConsole = alwaysDisplayInConsole
            self.clientAuthenticatorType = clientAuthenticatorType
            self.secret = secret
            self.registrationAccessToken = registrationAccessToken
            self.defaultRoles = defaultRoles
            self.redirectUris = redirectUris
            self.webOrigins = webOrigins
            self.notBefore = notBefore
            self.bearerOnly = bearerOnly
            self.consentRequired = consentRequired
            self.standardFlowEnabled = standardFlowEnabled
            self.implicitFlowEnabled = implicitFlowEnabled
            self.directAccessGrantsEnabled = directAccessGrantsEnabled
            self.serviceAccountsEnabled = serviceAccountsEnabled
            self.authorizationServicesEnabled = authorizationServicesEnabled
            self.directGrantsOnly = directGrantsOnly
            self.publicClient = publicClient
            self.frontchannelLogout = frontchannelLogout
            self.`protocol` = `protocol`
            self.attributes = attributes
            self.authenticationFlowBindingOverrides = authenticationFlowBindingOverrides
            self.fullScopeAllowed = fullScopeAllowed
            self.nodeReRegistrationTimeout = nodeReRegistrationTimeout
            self.registeredNodes = registeredNodes
            self.protocolMappers = protocolMappers
            self.clientTemplate = clientTemplate
            self.useTemplateConfig = useTemplateConfig
            self.useTemplateScope = useTemplateScope
            self.useTemplateMappers = useTemplateMappers
            self.defaultClientScopes = defaultClientScopes
            self.optionalClientScopes = optionalClientScopes
            self.authorizationSettings = authorizationSettings
            self.access = access
            self.origin = origin
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "clientId": clientId as Any,
                "name": name as Any,
                "description": description as Any,
                "type": type as Any,
                "rootUrl": rootUrl as Any,
                "adminUrl": adminUrl as Any,
                "baseUrl": baseUrl as Any,
                "surrogateAuthRequired": surrogateAuthRequired as Any,
                "enabled": enabled as Any,
                "alwaysDisplayInConsole": alwaysDisplayInConsole as Any,
                "clientAuthenticatorType": clientAuthenticatorType as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "registrationAccessToken": registrationAccessToken.map { _ in "hidden" } as Any,
                "defaultRoles": defaultRoles as Any,
                "redirectUris": redirectUris as Any,
                "webOrigins": webOrigins as Any,
                "notBefore": notBefore as Any,
                "bearerOnly": bearerOnly as Any,
                "consentRequired": consentRequired as Any,
                "standardFlowEnabled": standardFlowEnabled as Any,
                "implicitFlowEnabled": implicitFlowEnabled as Any,
                "directAccessGrantsEnabled": directAccessGrantsEnabled as Any,
                "serviceAccountsEnabled": serviceAccountsEnabled as Any,
                "authorizationServicesEnabled": authorizationServicesEnabled as Any,
                "directGrantsOnly": directGrantsOnly as Any,
                "publicClient": publicClient as Any,
                "frontchannelLogout": frontchannelLogout as Any,
                "protocol": `protocol` as Any,
                "attributes": attributes as Any,
                "authenticationFlowBindingOverrides": authenticationFlowBindingOverrides as Any,
                "fullScopeAllowed": fullScopeAllowed as Any,
                "nodeReRegistrationTimeout": nodeReRegistrationTimeout as Any,
                "registeredNodes": registeredNodes as Any,
                "protocolMappers": protocolMappers as Any,
                "clientTemplate": clientTemplate as Any,
                "useTemplateConfig": useTemplateConfig as Any,
                "useTemplateScope": useTemplateScope as Any,
                "useTemplateMappers": useTemplateMappers as Any,
                "defaultClientScopes": defaultClientScopes as Any,
                "optionalClientScopes": optionalClientScopes as Any,
                "authorizationSettings": authorizationSettings as Any,
                "access": access as Any,
                "origin": origin as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension KeycloakContracts2.Realms.Clients.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "clientId": clientId as Any,
                "name": name as Any,
                "description": description as Any,
                "type": type as Any,
                "rootUrl": rootUrl as Any,
                "adminUrl": adminUrl as Any,
                "baseUrl": baseUrl as Any,
                "surrogateAuthRequired": surrogateAuthRequired as Any,
                "enabled": enabled as Any,
                "alwaysDisplayInConsole": alwaysDisplayInConsole as Any,
                "clientAuthenticatorType": clientAuthenticatorType as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "registrationAccessToken": registrationAccessToken.map { _ in "hidden" } as Any,
                "defaultRoles": defaultRoles as Any,
                "redirectUris": redirectUris as Any,
                "webOrigins": webOrigins as Any,
                "notBefore": notBefore as Any,
                "bearerOnly": bearerOnly as Any,
                "consentRequired": consentRequired as Any,
                "standardFlowEnabled": standardFlowEnabled as Any,
                "implicitFlowEnabled": implicitFlowEnabled as Any,
                "directAccessGrantsEnabled": directAccessGrantsEnabled as Any,
                "serviceAccountsEnabled": serviceAccountsEnabled as Any,
                "authorizationServicesEnabled": authorizationServicesEnabled as Any,
                "directGrantsOnly": directGrantsOnly as Any,
                "publicClient": publicClient as Any,
                "frontchannelLogout": frontchannelLogout as Any,
                "protocol": `protocol` as Any,
                "attributes": attributes as Any,
                "authenticationFlowBindingOverrides": authenticationFlowBindingOverrides as Any,
                "fullScopeAllowed": fullScopeAllowed as Any,
                "nodeReRegistrationTimeout": nodeReRegistrationTimeout as Any,
                "registeredNodes": registeredNodes as Any,
                "protocolMappers": protocolMappers as Any,
                "clientTemplate": clientTemplate as Any,
                "useTemplateConfig": useTemplateConfig as Any,
                "useTemplateScope": useTemplateScope as Any,
                "useTemplateMappers": useTemplateMappers as Any,
                "defaultClientScopes": defaultClientScopes as Any,
                "optionalClientScopes": optionalClientScopes as Any,
                "authorizationSettings": authorizationSettings as Any,
                "access": access as Any,
                "origin": origin as Any,
            ],
            displayStyle: .struct
        )
    }
}
