import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct SendVerifyEmail: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var sendVerifyEmail: Keycloak.Path.Realm.User.SendVerifyEmail { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.SendVerifyEmail {
    public func send(clientId: String? = nil, lifespan: Int32? = nil, redirectUri: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.sendVerifyEmail.send(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.SendVerifyEmail.Request.SendQuery(clientId: clientId, lifespan: lifespan, redirectUri: redirectUri)
        )
    }
}
