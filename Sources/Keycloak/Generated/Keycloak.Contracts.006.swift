public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct AttackDetection: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var attackDetection: Keycloak.Path.Realm.AttackDetection { .init(contract: contract, realmHeld: realmHeld) }
}
