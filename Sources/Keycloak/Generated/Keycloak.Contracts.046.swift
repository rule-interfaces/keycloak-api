import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientsInitialAccess: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientsInitialAccess: Keycloak.Path.Realm.ClientsInitialAccess { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientsInitialAccess {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientInitialAccessPresentation] { try await self.contract.realms.clientsInitialAccess.list(realm: self.realmHeld) }

    public func create(expiration: Int32? = nil, count: Int32? = nil, webOrigins: [String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ClientInitialAccessCreatePresentation {
        try await self.contract.realms.clientsInitialAccess.create(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.ClientsInitialAccess.Request.Create(expiration: expiration, count: count, webOrigins: webOrigins)
        )
    }
}
