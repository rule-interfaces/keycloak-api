import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy {
    public struct Providers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy {
    public var providers: Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy.Providers { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy.Providers {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.PolicyProviderRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.policy.providers.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
