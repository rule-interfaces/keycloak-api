import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public struct Mappers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public var mappers: Keycloak.Path.Realm.IdentityProvider.Instance.Mappers { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Mappers {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderMapperRepresentation] {
        try await self.contract.realms.identityProvider.instances.mappers.list(realm: self.realmHeld, alias: self.alias)
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        identityProviderAlias: String? = nil,
        identityProviderMapper: String? = nil,
        config: [String: String]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.identityProvider.instances.mappers.create(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Create(
                id: id,
                name: name,
                identityProviderAlias: identityProviderAlias,
                identityProviderMapper: identityProviderMapper,
                config: config
            )
        )
    }
}
