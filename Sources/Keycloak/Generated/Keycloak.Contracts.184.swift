import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings.Realm {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Realm {
    public var available: Keycloak.Path.Realm.Client.ScopeMappings.Realm.Available { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Realm.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.scopeMappings.realm.available.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
