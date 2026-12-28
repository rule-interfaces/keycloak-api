import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Components: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var components: Keycloak.Path.Realm.Components { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Components {
    public func list(name: String? = nil, parent: String? = nil, providerId: String? = nil, type: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.ComponentRepresentation] {
        try await self.contract.realms.components.list(realm: self.realmHeld, KeycloakContracts2.Realms.Components.Request.ListQuery(name: name, parent: parent, providerId: providerId, type: type))
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        providerId: String? = nil,
        providerType: String? = nil,
        parentId: String? = nil,
        subType: String? = nil,
        config: [String: [String]]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.components.create(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.Components.Request.Create(id: id, name: name, providerId: providerId, providerType: providerType, parentId: parentId, subType: subType, config: config)
        )
    }
}
