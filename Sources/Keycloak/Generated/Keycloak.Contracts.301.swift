public import Keycloak_Types

extension Keycloak.Path.Realm.Workflow {
    public struct Activate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Workflow {
    public var activate: Keycloak.Path.Realm.Workflow.Activate { .init(contract: contract, realmHeld: realmHeld, id: id) }
}
