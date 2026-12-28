public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddModels: AddModels.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, clientScopeId: String, _ request: [Keycloak.ProtocolMapperRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "protocol-mappers/add-models"
        HTTP.Body.json([Keycloak.ProtocolMapperRepresentation].self)
    }
}
