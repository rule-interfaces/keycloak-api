import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope {
    public struct ScopeMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope {
    public var scopeMappings: Keycloak.Path.Realm.ClientScope.ScopeMappings { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation {
        try await self.contract.realms.clientScopes.scopeMappings.get(realm: self.realmHeld, clientScopeId: self.clientScopeId)
    }
}
