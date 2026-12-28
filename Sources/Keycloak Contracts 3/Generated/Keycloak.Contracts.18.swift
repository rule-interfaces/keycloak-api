public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MapperTypes: MapperTypes.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> [String: Keycloak.IdentityProviderMapperTypeRepresentation]
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mapper-types"
    }
}
