import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientTemplates: ClientTemplates.Interface, Sendable {
        public protocol Interface {
            var protocolMappers: KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers { get }
            var scopeMappings: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings { get }
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation]
            func create(realm: String, _ request: KeycloakContracts1.Realms.ClientTemplates.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, clientScopeId: String) async throws(Keycloak.Failure) -> Keycloak.ClientScopeRepresentation
            func replace(realm: String, clientScopeId: String, _ request: KeycloakContracts1.Realms.ClientTemplates.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, clientScopeId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "client-templates"
        HTTP.Body.json(KeycloakContracts1.Realms.ClientTemplates.Request.Create.self)
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        HTTP.Body.json(KeycloakContracts1.Realms.ClientTemplates.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
    }
}

extension KeycloakContracts1.Realms.ClientTemplates {
    public enum Request {}
}

extension KeycloakContracts1.Realms.ClientTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var `protocol`: String?
        public var attributes: [String: String]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            protocol: String? = nil,
            attributes: [String: String]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.`protocol` = `protocol`
            self.attributes = attributes
            self.protocolMappers = protocolMappers
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var `protocol`: String?
        public var attributes: [String: String]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            protocol: String? = nil,
            attributes: [String: String]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.`protocol` = `protocol`
            self.attributes = attributes
            self.protocolMappers = protocolMappers
        }
    }
}
