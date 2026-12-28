import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group {
    public struct Member: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group {
    public func member(_ userId: String) -> Keycloak.Path.Realm.Organization.Group.Member { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId, userId: userId) }
}

extension Keycloak.Path.Realm.Organization.Group.Member {
    public func add() async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.members.add(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, userId: self.userId)
    }

    public func delete() async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.members.delete(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, userId: self.userId)
    }
}
