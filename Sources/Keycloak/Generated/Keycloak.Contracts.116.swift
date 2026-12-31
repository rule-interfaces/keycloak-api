import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate {
    public struct ScopeMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate {
    public var scopeMappings: Keycloak.Path.Realm.ClientTemplate.ScopeMappings { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation {
        try await self.contract.realms.clientTemplates.scopeMappings.get(realm: self.realmHeld, clientScopeId: self.clientScopeId)
    }
}
