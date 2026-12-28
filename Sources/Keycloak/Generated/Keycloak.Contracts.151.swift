import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ClientSecret {
    public struct Rotated: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ClientSecret {
    public var rotated: Keycloak.Path.Realm.Client.ClientSecret.Rotated { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ClientSecret.Rotated {
    public func get() async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation {
        try await self.contract.realms.clients.clientSecret.rotated.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clients.clientSecret.rotated.delete(realm: self.realmHeld, clientUuid: self.clientUuid) }
}
