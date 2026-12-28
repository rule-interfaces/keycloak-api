public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Authz: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var authz: Keycloak.Path.Realm.Client.Authz { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
