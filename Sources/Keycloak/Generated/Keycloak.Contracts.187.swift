import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings.Client {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Client {
    public var available: Keycloak.Path.Realm.Client.ScopeMappings.Client.Available { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, client: client) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Client.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.scopeMappings.clients.available.list(realm: self.realmHeld, clientUuid: self.clientUuid, client: self.client)
    }
}
