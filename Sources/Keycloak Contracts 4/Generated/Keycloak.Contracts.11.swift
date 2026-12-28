import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FederatedIdentity: FederatedIdentity.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [Keycloak.FederatedIdentityRepresentation]
            func create(realm: String, userId: String, provider: String, _ request: KeycloakContracts4.Realms.Users.FederatedIdentity.Request.Create) async throws(Keycloak.Failure)
            func delete(realm: String, userId: String, provider: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentity: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.FederatedIdentity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "federated-identity"
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentity.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "federated-identity"
        \.provider
        HTTP.Body.json(KeycloakContracts4.Realms.Users.FederatedIdentity.Request.Create.self)
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentity.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "federated-identity"
        \.provider
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentity {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.FederatedIdentity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("identityProvider")
        public var identityProvider: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?

        public init(identityProvider: String? = nil, userId: String? = nil, userName: String? = nil) {
            self.identityProvider = identityProvider
            self.userId = userId
            self.userName = userName
        }
    }
}
