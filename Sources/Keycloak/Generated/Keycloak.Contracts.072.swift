import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public struct ReloadKeys: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public var reloadKeys: Keycloak.Path.Realm.IdentityProvider.Instance.ReloadKeys { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.ReloadKeys {
    public func get() async throws(Keycloak.Failure) -> Bool { try await self.contract.realms.identityProvider.instances.reloadKeys.get(realm: self.realmHeld, alias: self.alias) }
}
