import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct DefaultGroupsStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm {
    public func defaultGroups(_ groupId: String) -> Keycloak.Path.Realm.DefaultGroupsStep { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.DefaultGroupsStep {
    public func add() async throws(Keycloak.Failure) { try await self.contract.realms.defaultGroups.add(realm: self.realmHeld, groupId: self.groupId) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.defaultGroups.delete(realm: self.realmHeld, groupId: self.groupId) }
}
