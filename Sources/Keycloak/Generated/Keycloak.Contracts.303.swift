public import Keycloak_Types

extension Keycloak.Path.Realm.Workflow {
    public struct Deactivate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Workflow {
    public var deactivate: Keycloak.Path.Realm.Workflow.Deactivate { .init(contract: contract, realmHeld: realmHeld, id: id) }
}
