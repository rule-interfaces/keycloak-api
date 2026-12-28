import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm {
    public var available: Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm.Available { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Realm.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientTemplates.scopeMappings.realm.available.list(realm: self.realmHeld, clientScopeId: self.clientScopeId)
    }
}
