import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientsInitialAccess: ClientsInitialAccess.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.ClientInitialAccessPresentation]
            func create(realm: String, _ request: KeycloakContracts2.Realms.ClientsInitialAccess.Request.Create) async throws(Keycloak.Failure) -> Keycloak.ClientInitialAccessCreatePresentation
            func delete(realm: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.ClientsInitialAccess: HTTP.Interface {}

extension KeycloakContracts2.Realms.ClientsInitialAccess.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients-initial-access"
    }
}

extension KeycloakContracts2.Realms.ClientsInitialAccess.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients-initial-access"
        HTTP.Body.json(KeycloakContracts2.Realms.ClientsInitialAccess.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.ClientsInitialAccess.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients-initial-access"
        \.id
    }
}

extension KeycloakContracts2.Realms.ClientsInitialAccess {
    public enum Request {}
}

extension KeycloakContracts2.Realms.ClientsInitialAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiration: Int32?
        public var count: Int32?
        @Named("webOrigins")
        public var webOrigins: [String]?

        public init(expiration: Int32? = nil, count: Int32? = nil, webOrigins: [String]? = nil) {
            self.expiration = expiration
            self.count = count
            self.webOrigins = webOrigins
        }
    }
}
