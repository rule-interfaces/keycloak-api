import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm {
    public var composite: Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm.Composite { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientTemplates.scopeMappings.realm.composite.list(
            realm: self.realmHeld,
            clientScopeId: self.clientScopeId,
            KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
