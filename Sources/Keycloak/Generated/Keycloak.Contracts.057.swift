public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct GroupByPath: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var groupByPath: Keycloak.Path.Realm.GroupByPath { .init(contract: contract, realmHeld: realmHeld) }
}
