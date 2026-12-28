import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client {
    public var available: Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client.Available { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId, client: client) }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientTemplates.scopeMappings.clients.available.list(realm: self.realmHeld, clientScopeId: self.clientScopeId, client: self.client)
    }
}
