import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Component: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm {
    public func component(_ id: String) -> Keycloak.Path.Realm.Component { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.Component {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ComponentRepresentation { try await self.contract.realms.components.get(realm: self.realmHeld, id: self.id) }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        providerId: String? = nil,
        providerType: String? = nil,
        parentId: String? = nil,
        subType: String? = nil,
        config: [String: [String]]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.components.replace(
            realm: self.realmHeld,
            id: self.id,
            KeycloakContracts2.Realms.Components.Request.Replace(id: id, name: name, providerId: providerId, providerType: providerType, parentId: parentId, subType: subType, config: config)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.components.delete(realm: self.realmHeld, id: self.id) }
}
