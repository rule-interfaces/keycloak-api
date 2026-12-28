import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Sessions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var sessions: Keycloak.Path.Realm.User.Sessions { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.Sessions {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.UserSessionRepresentation] { try await self.contract.realms.users.sessions.list(realm: self.realmHeld, userId: self.userId) }
}
