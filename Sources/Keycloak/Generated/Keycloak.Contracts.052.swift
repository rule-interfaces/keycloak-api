import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct DefaultGroups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var defaultGroups: Keycloak.Path.Realm.DefaultGroups { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.DefaultGroups {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] { try await self.contract.realms.defaultGroups.list(realm: self.realmHeld) }
}
