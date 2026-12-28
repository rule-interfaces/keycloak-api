import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RolesById: RolesById.Interface, Sendable {
        public protocol Interface {
            var composites: KeycloakContracts3.Realms.RolesById.Composites { get }
            var management: KeycloakContracts3.Realms.RolesById.Management { get }
            func get(realm: String, roleId: String) async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation
            func replace(realm: String, roleId: String, _ request: KeycloakContracts3.Realms.RolesById.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, roleId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.RolesById: HTTP.Interface {}

extension KeycloakContracts3.Realms.RolesById.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
    }
}

extension KeycloakContracts3.Realms.RolesById.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        HTTP.Body.json(KeycloakContracts3.Realms.RolesById.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.RolesById.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
    }
}

extension KeycloakContracts3.Realms.RolesById {
    public enum Request {}
}

extension KeycloakContracts3.Realms.RolesById.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        @Named("scopeParamRequired")
        public var scopeParamRequired: Bool?
        public var composite: Bool?
        public var composites: Keycloak.Composites?
        @Named("clientRole")
        public var clientRole: Bool?
        @Named("containerId")
        public var containerId: String?
        public var attributes: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            scopeParamRequired: Bool? = nil,
            composite: Bool? = nil,
            composites: Keycloak.Composites? = nil,
            clientRole: Bool? = nil,
            containerId: String? = nil,
            attributes: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.scopeParamRequired = scopeParamRequired
            self.composite = composite
            self.composites = composites
            self.clientRole = clientRole
            self.containerId = containerId
            self.attributes = attributes
        }
    }
}
