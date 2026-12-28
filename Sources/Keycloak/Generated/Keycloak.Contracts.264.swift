import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById.Composites {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.RoleById.Composites {
    public func client(_ clientUuid: String) -> Keycloak.Path.Realm.RoleById.Composites.Client { .init(contract: contract, realmHeld: realmHeld, roleId: roleId, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.RoleById.Composites.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.rolesById.composites.clients.list(realm: self.realmHeld, roleId: self.roleId, clientUuid: self.clientUuid)
    }
}
