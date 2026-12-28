import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Group: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm {
    public func group(_ groupId: String) -> Keycloak.Path.Realm.Group { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group {
    public func get() async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation { try await self.contract.realms.groups.get(realm: self.realmHeld, groupId: self.groupId) }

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
        try await self.contract.realms.groups.replace(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.groups.delete(realm: self.realmHeld, groupId: self.groupId) }
}
