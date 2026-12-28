import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct ClientSecret: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var clientSecret: Keycloak.Path.Realm.Client.ClientSecret { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ClientSecret {
    public func get() async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation {
        try await self.contract.realms.clients.clientSecret.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func create() async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation {
        try await self.contract.realms.clients.clientSecret.create(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
