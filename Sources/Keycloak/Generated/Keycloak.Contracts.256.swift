import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role {
    public var groups: Keycloak.Path.Realm.Role.Groups { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role.Groups {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.roles.groups.list(
            realm: self.realmHeld,
            roleName: self.roleName,
            KeycloakContracts3.Realms.Roles.Groups.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max)
        )
    }
}
