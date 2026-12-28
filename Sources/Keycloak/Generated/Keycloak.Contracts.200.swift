import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client.Role {
    public var groups: Keycloak.Path.Realm.Client.Role.Groups { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}

extension Keycloak.Path.Realm.Client.Role.Groups {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.clients.roles.groups.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            roleName: self.roleName,
            KeycloakContracts2.Realms.Clients.Roles.Groups.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max)
        )
    }
}
