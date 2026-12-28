public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group {
    public struct Children: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group {
    public var children: Keycloak.Path.Realm.Group.Children { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.Children {
    public func list(
        briefRepresentation: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        search: String? = nil,
        subGroupsCount: Bool? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.groups.children.list(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Children.Request.ListQuery(briefRepresentation: briefRepresentation, exact: exact, first: first, max: max, search: search, subGroupsCount: subGroupsCount)
        )
    }

    public func create(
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
        _ = try await self.contract.realms.groups.children.create(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Children.Request.Create(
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

    public func createReply(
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
    ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.realms.groups.children.create(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Children.Request.Create(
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
}
