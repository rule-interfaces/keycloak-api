import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role.Composites {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
        package let targetClientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Role.Composites {
    public func client(_ targetClientUuid: String) -> Keycloak.Path.Realm.Client.Role.Composites.Client {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName, targetClientUuid: targetClientUuid)
    }
}

extension Keycloak.Path.Realm.Client.Role.Composites.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.roles.composites.clients.list(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName, targetClientUuid: self.targetClientUuid)
    }
}
