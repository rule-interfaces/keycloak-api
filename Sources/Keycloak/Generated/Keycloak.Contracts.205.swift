import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Component {
    public struct SubComponentTypes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Component {
    public var subComponentTypes: Keycloak.Path.Realm.Component.SubComponentTypes { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.Component.SubComponentTypes {
    public func list(type: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.ComponentTypeRepresentation] {
        try await self.contract.realms.components.subComponentTypes.list(realm: self.realmHeld, id: self.id, KeycloakContracts2.Realms.Components.SubComponentTypes.Request.ListQuery(type: type))
    }
}
