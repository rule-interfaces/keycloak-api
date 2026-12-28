public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group {
    public struct Children: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group {
    public var children: Keycloak.Path.Realm.Organization.Group.Children { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group.Children {
    public func list(exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil, subGroupsCount: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.organizations.groups.children.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Children.Request.ListQuery(exact: exact, first: first, max: max, search: search, subGroupsCount: subGroupsCount)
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
        _ = try await self.contract.realms.organizations.groups.children.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Children.Request.Create(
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
        try await self.contract.realms.organizations.groups.children.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.Children.Request.Create(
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
