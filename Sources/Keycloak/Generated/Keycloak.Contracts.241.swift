public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public var clients: Keycloak.Path.Realm.Organization.Group.RoleMappings.Clients { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}
