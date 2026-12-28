import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings {
    public var realm: Keycloak.Path.Realm.Client.ScopeMappings.Realm { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.scopeMappings.realm.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.scopeMappings.realm.create(realm: self.realmHeld, clientUuid: self.clientUuid, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.scopeMappings.realm.delete(realm: self.realmHeld, clientUuid: self.clientUuid, request)
    }
}
