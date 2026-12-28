public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct RolesById: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var rolesById: Keycloak.Path.Realm.RolesById { .init(contract: contract, realmHeld: realmHeld) }
}
