import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance.Mappers {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Mappers {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.IdentityProvider.Instance.Mappers.Item { .init(contract: contract, realmHeld: realmHeld, alias: alias, id: id) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Mappers.Item {
    public func get() async throws(Keycloak.Failure) -> Keycloak.IdentityProviderMapperRepresentation {
        try await self.contract.realms.identityProvider.instances.mappers.get(realm: self.realmHeld, alias: self.alias, id: self.id)
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        identityProviderAlias: String? = nil,
        identityProviderMapper: String? = nil,
        config: [String: String]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.identityProvider.instances.mappers.replace(
            realm: self.realmHeld,
            alias: self.alias,
            id: self.id,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Replace(
                id: id,
                name: name,
                identityProviderAlias: identityProviderAlias,
                identityProviderMapper: identityProviderMapper,
                config: config
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.identityProvider.instances.mappers.delete(realm: self.realmHeld, alias: self.alias, id: self.id) }
}
