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
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, _ query: KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.GetQuery) async throws(Keycloak.Failure) -> Keycloak.ClientProfilesRepresentation
            func replace(realm: String, _ request: KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-policies/profiles"
        HTTP.Query.form(KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.GetQuery.self)
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "client-policies/profiles"
        HTTP.Body.json(KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles {
    public enum Request {}
}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("include-global-profiles")
        public var includeGlobalProfiles: Bool?

        public init(includeGlobalProfiles: Bool? = nil) {
            self.includeGlobalProfiles = includeGlobalProfiles
        }
    }
}

extension KeycloakContracts1.Realms.ClientPolicies.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var profiles: [Keycloak.ClientProfileRepresentation]?
        @Named("globalProfiles")
        public var globalProfiles: [Keycloak.ClientProfileRepresentation]?

        public init(profiles: [Keycloak.ClientProfileRepresentation]? = nil, globalProfiles: [Keycloak.ClientProfileRepresentation]? = nil) {
            self.profiles = profiles
            self.globalProfiles = globalProfiles
        }
    }
}
