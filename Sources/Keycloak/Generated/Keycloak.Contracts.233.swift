import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct Member: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public func member(_ memberId: String) -> Keycloak.Path.Realm.Organization.Member { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, memberId: memberId) }
}

extension Keycloak.Path.Realm.Organization.Member {
    public func get() async throws(Keycloak.Failure) -> Keycloak.MemberRepresentation {
        try await self.contract.realms.organizations.members.get(realm: self.realmHeld, orgId: self.orgId, memberId: self.memberId)
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.members.delete(realm: self.realmHeld, orgId: self.orgId, memberId: self.memberId) }
}
