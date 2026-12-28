import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ProtocolMappers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation]
            func create(realm: String, clientUuid: String, _ request: KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, clientUuid: String, id: String) async throws(Keycloak.Failure) -> Keycloak.ProtocolMapperRepresentation
            func replace(realm: String, clientUuid: String, id: String, _ request: KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/models"
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/models"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/models"
        \.id
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/models"
        \.id
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/models"
        \.id
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var `protocol`: String?
        @Named("protocolMapper")
        public var protocolMapper: String?
        @Named("consentRequired")
        public var consentRequired: Bool?
        @Named("consentText")
        public var consentText: String?
        public var config: [String: String]?

        public init(
            id: String? = nil,
            name: String? = nil,
            protocol: String? = nil,
            protocolMapper: String? = nil,
            consentRequired: Bool? = nil,
            consentText: String? = nil,
            config: [String: String]? = nil
        ) {
            self.id = id
            self.name = name
            self.`protocol` = `protocol`
            self.protocolMapper = protocolMapper
            self.consentRequired = consentRequired
            self.consentText = consentText
            self.config = config
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var `protocol`: String?
        @Named("protocolMapper")
        public var protocolMapper: String?
        @Named("consentRequired")
        public var consentRequired: Bool?
        @Named("consentText")
        public var consentText: String?
        public var config: [String: String]?

        public init(
            id: String? = nil,
            name: String? = nil,
            protocol: String? = nil,
            protocolMapper: String? = nil,
            consentRequired: Bool? = nil,
            consentText: String? = nil,
            config: [String: String]? = nil
        ) {
            self.id = id
            self.name = name
            self.`protocol` = `protocol`
            self.protocolMapper = protocolMapper
            self.consentRequired = consentRequired
            self.consentText = consentText
            self.config = config
        }
    }
}
