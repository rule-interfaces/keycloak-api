import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group {
    public struct Members: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group {
    public var members: Keycloak.Path.Realm.Group.Members { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.Members {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.UserRepresentation] {
        try await self.contract.realms.groups.members.list(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Members.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max)
        )
    }
}
