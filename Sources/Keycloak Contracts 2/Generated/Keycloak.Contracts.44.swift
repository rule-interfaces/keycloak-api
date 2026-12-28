public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ProtocolMappers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddModels: AddModels.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, clientUuid: String, _ request: [Keycloak.ProtocolMapperRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/add-models"
        HTTP.Body.json([Keycloak.ProtocolMapperRepresentation].self)
    }
}
