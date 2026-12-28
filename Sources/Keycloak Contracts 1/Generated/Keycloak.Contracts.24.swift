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

extension KeycloakContracts1.Realms.ClientPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, _ query: KeycloakContracts1.Realms.ClientPolicies.Policies.Request.GetQuery) async throws(Keycloak.Failure) -> Keycloak.ClientPoliciesRepresentation
            func replace(realm: String, _ request: KeycloakContracts1.Realms.ClientPolicies.Policies.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Policies: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientPolicies.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-policies/policies"
        HTTP.Query.form(KeycloakContracts1.Realms.ClientPolicies.Policies.Request.GetQuery.self)
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Policies.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "client-policies/policies"
        HTTP.Body.json(KeycloakContracts1.Realms.ClientPolicies.Policies.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Policies {
    public enum Request {}
}

extension KeycloakContracts1.Realms.ClientPolicies.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("include-global-policies")
        public var includeGlobalPolicies: Bool?

        public init(includeGlobalPolicies: Bool? = nil) {
            self.includeGlobalPolicies = includeGlobalPolicies
        }
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var policies: [Keycloak.ClientPolicyRepresentation]?
        @Named("globalPolicies")
        public var globalPolicies: [Keycloak.ClientPolicyRepresentation]?

        public init(policies: [Keycloak.ClientPolicyRepresentation]? = nil, globalPolicies: [Keycloak.ClientPolicyRepresentation]? = nil) {
            self.policies = policies
            self.globalPolicies = globalPolicies
        }
    }
}
