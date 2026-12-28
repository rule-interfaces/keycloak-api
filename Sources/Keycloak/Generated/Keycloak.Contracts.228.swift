public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Groups {
    public struct GroupByPath: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization.Groups {
    public var groupByPath: Keycloak.Path.Realm.Organization.Groups.GroupByPath { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}
