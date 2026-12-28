import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTemplateRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var `protocol`: String?
        @Named("fullScopeAllowed")
        public var fullScopeAllowed: Bool?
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
        @Named("publicClient")
        public var publicClient: Bool?
        @Named("frontchannelLogout")
        public var frontchannelLogout: Bool?
        public var attributes: [String: String]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            protocol: String? = nil,
            fullScopeAllowed: Bool? = nil,
            bearerOnly: Bool? = nil,
            consentRequired: Bool? = nil,
            standardFlowEnabled: Bool? = nil,
            implicitFlowEnabled: Bool? = nil,
            directAccessGrantsEnabled: Bool? = nil,
            serviceAccountsEnabled: Bool? = nil,
            publicClient: Bool? = nil,
            frontchannelLogout: Bool? = nil,
            attributes: [String: String]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.`protocol` = `protocol`
            self.fullScopeAllowed = fullScopeAllowed
            self.bearerOnly = bearerOnly
            self.consentRequired = consentRequired
            self.standardFlowEnabled = standardFlowEnabled
            self.implicitFlowEnabled = implicitFlowEnabled
            self.directAccessGrantsEnabled = directAccessGrantsEnabled
            self.serviceAccountsEnabled = serviceAccountsEnabled
            self.publicClient = publicClient
            self.frontchannelLogout = frontchannelLogout
            self.attributes = attributes
            self.protocolMappers = protocolMappers
        }
    }
}
