public import Keycloak_Types

extension Keycloak.Path.Realm.Workflows {
    public struct Scheduled: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Workflows {
    public var scheduled: Keycloak.Path.Realm.Workflows.Scheduled { .init(contract: contract, realmHeld: realmHeld) }
}
