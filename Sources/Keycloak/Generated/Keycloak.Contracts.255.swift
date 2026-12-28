import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role.Composites {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
        package let targetClientUuid: String
    }
}

extension Keycloak.Path.Realm.Role.Composites {
    public func client(_ targetClientUuid: String) -> Keycloak.Path.Realm.Role.Composites.Client {
        .init(contract: contract, realmHeld: realmHeld, roleName: roleName, targetClientUuid: targetClientUuid)
    }
}

extension Keycloak.Path.Realm.Role.Composites.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.roles.composites.clients.list(realm: self.realmHeld, roleName: self.roleName, targetClientUuid: self.targetClientUuid)
    }
}
