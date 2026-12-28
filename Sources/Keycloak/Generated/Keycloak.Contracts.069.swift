import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public struct MapperTypes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public var mapperTypes: Keycloak.Path.Realm.IdentityProvider.Instance.MapperTypes { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.MapperTypes {
    public func get() async throws(Keycloak.Failure) -> [String: Keycloak.IdentityProviderMapperTypeRepresentation] {
        try await self.contract.realms.identityProvider.instances.mapperTypes.get(realm: self.realmHeld, alias: self.alias)
    }
}
