import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Member {
    public struct Organizations: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organization.Member {
    public var organizations: Keycloak.Path.Realm.Organization.Member.Organizations { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, memberId: memberId) }
}

extension Keycloak.Path.Realm.Organization.Member.Organizations {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation] {
        try await self.contract.realms.organizations.members.organizations.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            memberId: self.memberId,
            KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmOrgIdQuery(briefRepresentation: briefRepresentation)
        )
    }
}
