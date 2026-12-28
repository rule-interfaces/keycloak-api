public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientScopeId: String, client: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/clients"
        \.client
        "available"
    }
}
