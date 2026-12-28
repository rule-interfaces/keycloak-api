import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group {
    public struct Members: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group {
    public var members: Keycloak.Path.Realm.Organization.Group.Members { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group.Members {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.MemberRepresentation] {
        try await self.contract.realms.organizations.groups.members.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Members.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max)
        )
    }
}
