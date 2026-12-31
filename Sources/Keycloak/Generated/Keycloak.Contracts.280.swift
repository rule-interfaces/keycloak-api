import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct ResetPasswordEmail: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var resetPasswordEmail: Keycloak.Path.Realm.User.ResetPasswordEmail { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.ResetPasswordEmail {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func send(clientId: String? = nil, redirectUri: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.resetPasswordEmail.send(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.ResetPasswordEmail.Request.SendQuery(clientId: clientId, redirectUri: redirectUri)
        )
    }
}
