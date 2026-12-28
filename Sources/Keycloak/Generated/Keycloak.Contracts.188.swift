import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ScopeMappings.Client {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Client {
    public var composite: Keycloak.Path.Realm.Client.ScopeMappings.Client.Composite { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, client: client) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings.Client.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.scopeMappings.clients.composite.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            client: self.client,
            KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
