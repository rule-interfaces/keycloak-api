public import Keycloak_Types

extension Keycloak.Path.Realm.Organizations {
    public struct Member: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organizations {
    public func member(_ memberId: String) -> Keycloak.Path.Realm.Organizations.Member { .init(contract: contract, realmHeld: realmHeld, memberId: memberId) }
}
