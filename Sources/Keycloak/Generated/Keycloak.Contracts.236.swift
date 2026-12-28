public import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Member {
    public struct MembershipType: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organization.Member {
    public var membershipType: Keycloak.Path.Realm.Organization.Member.MembershipType { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, memberId: memberId) }
}

extension Keycloak.Path.Realm.Organization.Member.MembershipType {
    public func replace(_ request: KeycloakContracts3.Realms.Organizations.Members.MembershipType.Request.ReplaceBody) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.members.membershipType.replace(realm: self.realmHeld, orgId: self.orgId, memberId: self.memberId, request)
    }
}
