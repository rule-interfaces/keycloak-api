public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Installation {
    public struct Providers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Installation {
    public var providers: Keycloak.Path.Realm.Client.Installation.Providers { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
