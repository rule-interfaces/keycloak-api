import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct GroupByPathStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let path: String
    }
}

extension Keycloak.Path.Realm {
    public func groupByPath(_ path: String) -> Keycloak.Path.Realm.GroupByPathStep { .init(contract: contract, realmHeld: realmHeld, path: path) }
}

extension Keycloak.Path.Realm.GroupByPathStep {
    public func get() async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation { try await self.contract.realms.groupByPath.get(realm: self.realmHeld, path: self.path) }
}
