import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func create(
                realm: String,
                clientUuid: String,
                _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Request.Create
            ) async throws(Keycloak.Failure) -> Keycloak.PolicyEvaluationResponse
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/permission/evaluate"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var context: [String: [String: String]]?
        public var resources: [Keycloak.ResourceRepresentation]?
        @Named("resourceType")
        public var resourceType: String?
        @Named("clientId")
        public var clientId: String?
        @Named("userId")
        public var userId: String?
        @Named("roleIds")
        public var roleIds: [String]?
        public var entitlements: Bool?

        public init(
            context: [String: [String: String]]? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            resourceType: String? = nil,
            clientId: String? = nil,
            userId: String? = nil,
            roleIds: [String]? = nil,
            entitlements: Bool? = nil
        ) {
            self.context = context
            self.resources = resources
            self.resourceType = resourceType
            self.clientId = clientId
            self.userId = userId
            self.roleIds = roleIds
            self.entitlements = entitlements
        }
    }
}
