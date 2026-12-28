import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public func client(_ client: String) -> Keycloak.Path.Realm.Client.ScopeMappings.Client { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, client: client) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.scopeMappings.clients.list(realm: self.realmHeld, clientUuid: self.clientUuid, client: self.client)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.scopeMappings.clients.create(realm: self.realmHeld, clientUuid: self.clientUuid, client: self.client, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.scopeMappings.clients.delete(realm: self.realmHeld, clientUuid: self.clientUuid, client: self.client, request)
    }
}
