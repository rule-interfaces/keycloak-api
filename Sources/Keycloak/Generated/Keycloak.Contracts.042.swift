import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientSessionStats: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientSessionStats: Keycloak.Path.Realm.ClientSessionStats { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientSessionStats {
    public func list() async throws(Keycloak.Failure) -> [[String: String]] { try await self.contract.realms.clientSessionStats.list(realm: self.realmHeld) }
}
