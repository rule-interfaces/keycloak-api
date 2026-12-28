import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Keys: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var keys: Keycloak.Path.Realm.Keys { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Keys {
    public func get() async throws(Keycloak.Failure) -> Keycloak.KeysMetadataRepresentation { try await self.contract.realms.keys.get(realm: self.realmHeld) }
}
