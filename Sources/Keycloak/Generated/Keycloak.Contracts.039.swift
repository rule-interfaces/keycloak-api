public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientRegistrationPolicy: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientRegistrationPolicy: Keycloak.Path.Realm.ClientRegistrationPolicy { .init(contract: contract, realmHeld: realmHeld) }
}
