public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScopeMappings: ScopeMappings.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients { get }
            var realm: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm { get }
            func get(realm: String, clientScopeId: String) async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings"
    }
}
