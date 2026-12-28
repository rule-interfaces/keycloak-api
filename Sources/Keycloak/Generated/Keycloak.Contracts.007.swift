public import Keycloak_Types

extension Keycloak.Path.Realm.AttackDetection {
    public struct BruteForce: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.AttackDetection {
    public var bruteForce: Keycloak.Path.Realm.AttackDetection.BruteForce { .init(contract: contract, realmHeld: realmHeld) }
}
