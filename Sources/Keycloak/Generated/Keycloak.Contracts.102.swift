public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public var clients: Keycloak.Path.Realm.ClientScope.ScopeMappings.Clients { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}
