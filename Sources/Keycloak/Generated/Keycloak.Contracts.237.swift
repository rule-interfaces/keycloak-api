import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct Group: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public func group(_ groupId: String) -> Keycloak.Path.Realm.Organization.Group { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group {
    public func get(subGroupsCount: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation {
        try await self.contract.realms.organizations.groups.get(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Request.GetQuery(subGroupsCount: subGroupsCount)
        )
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        path: String? = nil,
        parentId: String? = nil,
        subGroupCount: Int64? = nil,
        subGroups: [Keycloak.GroupRepresentation]? = nil,
        attributes: [String: [String]]? = nil,
        realmRoles: [String]? = nil,
        clientRoles: [String: [String]]? = nil,
        access: [String: Bool]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.replace(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Request.Replace(
                id: id,
                name: name,
                description: description,
                path: path,
                parentId: parentId,
                subGroupCount: subGroupCount,
                subGroups: subGroups,
                attributes: attributes,
                realmRoles: realmRoles,
                clientRoles: clientRoles,
                access: access
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.groups.delete(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId) }
}
