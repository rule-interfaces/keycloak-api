public import Keycloak_Types

extension Keycloak.Path.Realm.Organizations {
    public struct Members: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Organizations {
    public var members: Keycloak.Path.Realm.Organizations.Members { .init(contract: contract, realmHeld: realmHeld) }
}
