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
    public struct ClientTypes: ClientTypes.Interface, Sendable {
        public protocol Interface {
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.ClientTypesRepresentation
            func replace(realm: String, _ request: KeycloakContracts1.Realms.ClientTypes.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientTypes: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-types"
    }
}

extension KeycloakContracts1.Realms.ClientTypes.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "client-types"
        HTTP.Body.json(KeycloakContracts1.Realms.ClientTypes.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.ClientTypes {
    public enum Request {}
}

extension KeycloakContracts1.Realms.ClientTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("client-types")
        public var clientTypes: [Keycloak.ClientTypeRepresentation]?
        @Named("global-client-types")
        public var globalClientTypes: [Keycloak.ClientTypeRepresentation]?

        public init(clientTypes: [Keycloak.ClientTypeRepresentation]? = nil, globalClientTypes: [Keycloak.ClientTypeRepresentation]? = nil) {
            self.clientTypes = clientTypes
            self.globalClientTypes = globalClientTypes
        }
    }
}
