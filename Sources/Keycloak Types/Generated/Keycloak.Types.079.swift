import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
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
        public var name: String?
        public var claims: Keycloak.ApplicationRepresentation.Claims?

        @inline(never)
        public init(
            id: String? = nil,
            clientId: String? = nil,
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
            origin: String? = nil,
            name: String? = nil,
            claims: Keycloak.ApplicationRepresentation.Claims? = nil
        ) {
            self.id = id
            self.clientId = clientId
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
            self.name = name
            self.claims = claims
        }
    }
}

extension Keycloak.ApplicationRepresentation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claims: Hashable, Sendable, JSON.Coded {
        public var name: Bool?
        public var username: Bool?
        public var profile: Bool?
        public var picture: Bool?
        public var website: Bool?
        public var email: Bool?
        public var gender: Bool?
        public var locale: Bool?
        public var address: Bool?
        public var phone: Bool?

        public init(
            name: Bool? = nil,
            username: Bool? = nil,
            profile: Bool? = nil,
            picture: Bool? = nil,
            website: Bool? = nil,
            email: Bool? = nil,
            gender: Bool? = nil,
            locale: Bool? = nil,
            address: Bool? = nil,
            phone: Bool? = nil
        ) {
            self.name = name
            self.username = username
            self.profile = profile
            self.picture = picture
            self.website = website
            self.email = email
            self.gender = gender
            self.locale = locale
            self.address = address
            self.phone = phone
        }
    }
}
