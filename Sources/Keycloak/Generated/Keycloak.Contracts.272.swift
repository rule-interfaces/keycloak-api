import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct DisableCredentialTypes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var disableCredentialTypes: Keycloak.Path.Realm.User.DisableCredentialTypes { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.DisableCredentialTypes {
    public func disable(_ request: [String]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.disableCredentialTypes.disable(realm: self.realmHeld, userId: self.userId, request)
    }
}
