public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public struct ProtocolStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public var `protocol`: Keycloak.Path.Realm.ClientScope.ProtocolMappers.ProtocolStep { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}
