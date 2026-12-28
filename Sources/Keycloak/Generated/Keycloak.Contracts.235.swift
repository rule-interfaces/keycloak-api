import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Member {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organization.Member {
    public var groups: Keycloak.Path.Realm.Organization.Member.Groups { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, memberId: memberId) }
}

extension Keycloak.Path.Realm.Organization.Member.Groups {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.organizations.members.groups.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            memberId: self.memberId,
            KeycloakContracts3.Realms.Organizations.Members.Groups.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max, search: search)
        )
    }
}
