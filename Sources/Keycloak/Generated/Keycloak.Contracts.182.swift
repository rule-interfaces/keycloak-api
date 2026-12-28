public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public var clients: Keycloak.Path.Realm.Client.ScopeMappings.Clients { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
