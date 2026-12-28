public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate {
    public struct ProtocolMappers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate {
    public var protocolMappers: Keycloak.Path.Realm.ClientTemplate.ProtocolMappers { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}
