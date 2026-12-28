public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public var groups: Keycloak.Path.Realm.Organization.Groups { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Groups {
    public func list(
        briefRepresentation: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        populateHierarchy: Bool? = nil,
        q: String? = nil,
        search: String? = nil,
        subGroupsCount: Bool? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.organizations.groups.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Groups.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                exact: exact,
                first: first,
                max: max,
                populateHierarchy: populateHierarchy,
                q: q,
                search: search,
                subGroupsCount: subGroupsCount
            )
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
        _ = try await self.contract.realms.organizations.groups.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Groups.Request.Create(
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
        try await self.contract.realms.organizations.groups.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Groups.Request.Create(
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
