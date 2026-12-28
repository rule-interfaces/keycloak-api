public import Byte
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Installation {
    public struct Provider: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let providerId: String
    }
}

extension Keycloak.Path.Realm.Client.Installation {
    public func provider(_ providerId: String) -> Keycloak.Path.Realm.Client.Installation.Provider { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, providerId: providerId) }
}

extension Keycloak.Path.Realm.Client.Installation.Provider {
    public func get() async throws(Keycloak.Failure) -> [Byte] {
        try await self.contract.realms.clients.installation.providers.get(realm: self.realmHeld, clientUuid: self.clientUuid, providerId: self.providerId)
    }
}
