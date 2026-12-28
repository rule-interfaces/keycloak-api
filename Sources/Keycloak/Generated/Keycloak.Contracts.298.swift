import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Group: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.User {
    public func group(_ groupId: String) -> Keycloak.Path.Realm.User.Group { .init(contract: contract, realmHeld: realmHeld, userId: userId, groupId: groupId) }
}

extension Keycloak.Path.Realm.User.Group {
    public func add() async throws(Keycloak.Failure) { try await self.contract.realms.users.groups.add(realm: self.realmHeld, userId: self.userId, groupId: self.groupId) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.users.groups.delete(realm: self.realmHeld, userId: self.userId, groupId: self.groupId) }
}
