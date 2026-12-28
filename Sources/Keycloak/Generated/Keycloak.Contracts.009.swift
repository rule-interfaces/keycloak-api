public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.AttackDetection.BruteForce {
    public struct User: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.AttackDetection.BruteForce {
    public func user(_ userId: String) -> Keycloak.Path.Realm.AttackDetection.BruteForce.User { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.AttackDetection.BruteForce.User {
    public func get() async throws(Keycloak.Failure) -> JSON { try await self.contract.realms.attackDetection.bruteForce.users.get(realm: self.realmHeld, userId: self.userId) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.attackDetection.bruteForce.users.delete(realm: self.realmHeld, userId: self.userId) }
}
