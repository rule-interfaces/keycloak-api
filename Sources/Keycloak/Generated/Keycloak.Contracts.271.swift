import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Credentials: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var credentials: Keycloak.Path.Realm.User.Credentials { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.Credentials {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.CredentialRepresentation] { try await self.contract.realms.users.credentials.list(realm: self.realmHeld, userId: self.userId) }
}
