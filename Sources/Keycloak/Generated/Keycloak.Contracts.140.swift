import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Settings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var settings: Keycloak.Path.Realm.Client.Authz.ResourceServer.Settings { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Settings {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ResourceServerRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.settings.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
