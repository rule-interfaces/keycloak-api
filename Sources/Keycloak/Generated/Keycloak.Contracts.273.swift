public import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct ExecuteActionsEmail: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var executeActionsEmail: Keycloak.Path.Realm.User.ExecuteActionsEmail { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.ExecuteActionsEmail {
    public func send(_ query: KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Request.SendQuery, _ request: [String]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.executeActionsEmail.send(realm: self.realmHeld, userId: self.userId, query, request)
    }
}
