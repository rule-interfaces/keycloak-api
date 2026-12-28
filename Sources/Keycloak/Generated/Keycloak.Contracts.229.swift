import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Groups {
    public struct GroupByPathStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let path: String
    }
}

extension Keycloak.Path.Realm.Organization.Groups {
    public func groupByPath(_ path: String) -> Keycloak.Path.Realm.Organization.Groups.GroupByPathStep { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, path: path) }
}

extension Keycloak.Path.Realm.Organization.Groups.GroupByPathStep {
    public func get(briefRepresentation: Bool? = nil, subGroupsCount: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation {
        try await self.contract.realms.organizations.groups.groupByPath.get(
            realm: self.realmHeld,
            orgId: self.orgId,
            path: self.path,
            KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Request.GetQuery(briefRepresentation: briefRepresentation, subGroupsCount: subGroupsCount)
        )
    }
}
