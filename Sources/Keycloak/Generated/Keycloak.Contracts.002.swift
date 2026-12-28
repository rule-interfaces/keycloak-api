public import HTTP
public import HTTP_Router_Interface
public import Interface
import Keycloak_Contracts_1
import Keycloak_Contracts_2
import Keycloak_Contracts_3
import Keycloak_Contracts_4
public import Keycloak_Types

extension KeycloakContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var realms: KeycloakContracts.API.Realms { get }
        }
    }
}

extension KeycloakContracts.API: HTTP.Interface {}

extension Keycloak {
    public struct Path: Sendable {
        package let contract: KeycloakContracts.API

        public init(_ api: KeycloakContracts.API) { contract = api }
    }
}
