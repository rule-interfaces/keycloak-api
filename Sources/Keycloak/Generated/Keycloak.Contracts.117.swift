public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ScopeMappings {
    public var clients: Keycloak.Path.Realm.ClientTemplate.ScopeMappings.Clients { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}
