public import Byte
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public struct Export: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public var export: Keycloak.Path.Realm.IdentityProvider.Instance.Export { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Export {
    public func get(format: String? = nil) async throws(Keycloak.Failure) -> [Byte] {
        try await self.contract.realms.identityProvider.instances.export.get(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Request.GetQuery(format: format)
        )
    }
}
