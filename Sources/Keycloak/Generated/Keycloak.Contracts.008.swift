import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.AttackDetection.BruteForce {
    public struct Users: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.AttackDetection.BruteForce {
    public var users: Keycloak.Path.Realm.AttackDetection.BruteForce.Users { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.AttackDetection.BruteForce.Users {
    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.attackDetection.bruteForce.users.delete(realm: self.realmHeld) }
}
