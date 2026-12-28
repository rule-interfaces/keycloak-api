import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client {
    public var composite: Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client.Composite { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId, client: client) }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Client.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientTemplates.scopeMappings.clients.composite.list(
            realm: self.realmHeld,
            clientScopeId: self.clientScopeId,
            client: self.client,
            KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
