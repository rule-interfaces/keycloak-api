public import Keycloak_Types

extension Keycloak.Path.Realm.User.Credential {
    public struct MoveAfter: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let credentialId: String
    }
}

extension Keycloak.Path.Realm.User.Credential {
    public var moveAfter: Keycloak.Path.Realm.User.Credential.MoveAfter { .init(contract: contract, realmHeld: realmHeld, userId: userId, credentialId: credentialId) }
}
