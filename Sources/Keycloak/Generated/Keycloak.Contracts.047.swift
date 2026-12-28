import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientsInitialAccess {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.ClientsInitialAccess {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.ClientsInitialAccess.Item { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.ClientsInitialAccess.Item {
    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clientsInitialAccess.delete(realm: self.realmHeld, id: self.id) }
}
